using System.Net;
using System.Net.Http.Headers;
using System.Net.Sockets;
using System.Reflection;
using System.Text;
using System.Text.Json;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Handlers;
using MyFirstHttp.Framework.Http;
using MyFirstHttp.Framework.Registry;

[TestClass]
public class HttpEngineTests
{
    [TestMethod]
    public async Task HandleAsync_UnknownRoute_Returns404()
    {
        using var portReservation = new TcpListener(IPAddress.Loopback, 0);
        portReservation.Start();
        var port = ((IPEndPoint)portReservation.LocalEndpoint).Port;
        portReservation.Stop();

        using var listener = new HttpListener();
        listener.Prefixes.Add($"http://127.0.0.1:{port}/");
        listener.Start();
        var contextTask = listener.GetContextAsync();

        using var client = new HttpClient();
        var responseTask = client.GetAsync($"http://127.0.0.1:{port}/not-a-route");
        var context = await contextTask.WaitAsync(TimeSpan.FromSeconds(5));
        var handler = new ControllerHandler(new EmptyControllerRegistry(), new NotFoundHandler());

        await handler.HandleAsync(context);
        using var response = await responseTask;

        Assert.AreEqual(HttpStatusCode.NotFound, response.StatusCode);
    }

    [TestMethod]
    public async Task BindAsync_PreservesRawJsonBody()
    {
        const string json = "{\"name\":\"Test card\",\"cost\":12}";
        var values = await BindRequestAsync(
            HttpMethod.Post,
            json,
            "application/json",
            typeof(TestActions).GetMethod(nameof(TestActions.JsonAction))!.GetParameters());

        Assert.AreEqual(json, values[0]);
    }

    [TestMethod]
    public async Task BindAsync_CombinesRouteAndQueryValues_AndConvertsTypes()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.RouteAction))!.GetParameters();
        var values = await BindRequestAsync(
            HttpMethod.Get,
            string.Empty,
            null,
            parameters,
            "/?enabled=true&mode=Rare",
            new Dictionary<string, string> { ["id"] = "42" });

        Assert.AreEqual(42, values[0]);
        Assert.AreEqual(true, values[1]);
        Assert.AreEqual(CardMode.Rare, values[2]);
    }

    [TestMethod]
    public async Task BindAsync_ParsesUrlEncodedFormValues()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.FormAction))!.GetParameters();
        var values = await BindRequestAsync(
            HttpMethod.Post,
            "username=alice&rememberMe=1",
            "application/x-www-form-urlencoded",
            parameters);

        Assert.AreEqual("alice", values[0]);
        Assert.AreEqual(true, values[1]);
    }

    [TestMethod]
    public async Task BindAsync_MissingRequiredValue_ThrowsParameterBindingException()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.RequiredAction))!.GetParameters();

        await TestAssert.ThrowsExceptionAsync<ParameterBindingException>(() => BindRequestAsync(
            HttpMethod.Get, string.Empty, null, parameters));
    }

    [TestMethod]
    public async Task BindAsync_UsesDefaultAndNullableValues_WhenMissing()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.OptionalAction))!.GetParameters();
        var values = await BindRequestAsync(HttpMethod.Get, string.Empty, null, parameters);

        Assert.AreEqual(7, values[0]);
        Assert.IsNull(values[1]);
    }

    [TestMethod]
    public async Task BindAsync_ConvertsNumericBooleanAndCaseInsensitiveEnum()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.RouteAction))!.GetParameters();
        var values = await BindRequestAsync(
            HttpMethod.Get, string.Empty, null, parameters,
            "/?enabled=1&mode=rare",
            new Dictionary<string, string> { ["id"] = "9" });

        Assert.AreEqual(9, values[0]);
        Assert.AreEqual(true, values[1]);
        Assert.AreEqual(CardMode.Rare, values[2]);
    }

    [TestMethod]
    public async Task BindAsync_InvalidValue_ThrowsParameterBindingException()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.InvalidAction))!.GetParameters();

        await TestAssert.ThrowsExceptionAsync<ParameterBindingException>(() => BindRequestAsync(
            HttpMethod.Get,
            string.Empty,
            null,
            parameters,
            "/?id=not-a-number"));
    }

    [TestMethod]
    public async Task ControllerHandler_MissingRequiredParameter_Returns400()
    {
        var registry = CreateRegistry(nameof(HandlerActions.Required));
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test");
        Assert.AreEqual(HttpStatusCode.BadRequest, result.StatusCode);
    }

    [TestMethod]
    public async Task ControllerHandler_UnsupportedMethod_Returns405()
    {
        var registry = new TestControllerRegistry(true, null);
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Post, "/test");
        Assert.AreEqual(HttpStatusCode.MethodNotAllowed, result.StatusCode);
        StringAssert.Contains(result.Body, "405");
    }

    [TestMethod]
    public async Task ControllerHandler_UnknownActionOnKnownController_Returns404()
    {
        var registry = new TestControllerRegistry(true, null, false);
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test/missing");
        Assert.AreEqual(HttpStatusCode.NotFound, result.StatusCode);
    }

    [TestMethod]
    public async Task ControllerHandler_ActionException_Returns500()
    {
        var registry = CreateRegistry(nameof(HandlerActions.Fail));
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test");
        Assert.AreEqual(HttpStatusCode.InternalServerError, result.StatusCode);
        StringAssert.Contains(result.Body, "500");
    }

    [TestMethod]
    public async Task ControllerHandler_ActionJsonException_Returns400()
    {
        var registry = CreateRegistry(nameof(HandlerActions.InvalidJson));
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test");
        Assert.AreEqual(HttpStatusCode.BadRequest, result.StatusCode);
        StringAssert.Contains(result.Body, "JSON");
    }

    [TestMethod]
    public async Task ControllerHandler_StringResult_Returns200AndBody()
    {
        var registry = CreateRegistry(nameof(HandlerActions.Success));
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test");
        Assert.AreEqual(HttpStatusCode.OK, result.StatusCode);
        Assert.AreEqual("handled", result.Body);
    }

    [TestMethod]
    public async Task ControllerHandler_NullResult_ReturnsOkText()
    {
        var registry = CreateRegistry(nameof(HandlerActions.NullResult));
        var result = await SendThroughHandlerAsync(new ControllerHandler(registry, new NotFoundHandler()),
            HttpMethod.Get, "/test");
        Assert.AreEqual(HttpStatusCode.OK, result.StatusCode);
        Assert.AreEqual("OK", result.Body);
    }

    [TestMethod]
    public async Task BindAsync_ConvertsGuidAndNullableInteger()
    {
        var expectedId = Guid.NewGuid();
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.GuidAction))!.GetParameters();
        var values = await BindRequestAsync(HttpMethod.Get, string.Empty, null, parameters,
            $"/?id={expectedId}&count=12");
        Assert.AreEqual(expectedId, values[0]);
        Assert.AreEqual(12, values[1]);
    }

    [TestMethod]
    public async Task BindAsync_ConvertsZeroBooleanToFalse()
    {
        var parameters = typeof(TestActions).GetMethod(nameof(TestActions.BooleanAction))!.GetParameters();
        var values = await BindRequestAsync(HttpMethod.Get, string.Empty, null, parameters, "/?enabled=0");
        Assert.AreEqual(false, values[0]);
    }

    private static TestControllerRegistry CreateRegistry(string methodName)
    {
        var controller = new HandlerActions();
        var method = typeof(HandlerActions).GetMethod(methodName)!;
        return new TestControllerRegistry(true, new ActionDescriptor(method, "GET", controller, ""));
    }

    private static async Task<(HttpStatusCode StatusCode, string Body)> SendThroughHandlerAsync(
        IRequestHandler handler, HttpMethod method, string path)
    {
        using var portReservation = new TcpListener(IPAddress.Loopback, 0);
        portReservation.Start();
        var port = ((IPEndPoint)portReservation.LocalEndpoint).Port;
        portReservation.Stop();

        using var listener = new HttpListener();
        listener.Prefixes.Add($"http://127.0.0.1:{port}/");
        listener.Start();
        var contextTask = listener.GetContextAsync();
        using var client = new HttpClient();
        using var request = new HttpRequestMessage(method, $"http://127.0.0.1:{port}{path}");
        var responseTask = client.SendAsync(request);
        var context = await contextTask.WaitAsync(TimeSpan.FromSeconds(5));
        await handler.HandleAsync(context);
        using var response = await responseTask.WaitAsync(TimeSpan.FromSeconds(5));
        var body = await response.Content.ReadAsStringAsync();
        return (response.StatusCode, body);
    }

    private static async Task<object?[]> BindRequestAsync(
        HttpMethod method,
        string body,
        string? contentType,
        ParameterInfo[] parameters,
        string pathAndQuery = "/",
        IReadOnlyDictionary<string, string>? routeValues = null)
    {
        using var portReservation = new TcpListener(IPAddress.Loopback, 0);
        portReservation.Start();
        var port = ((IPEndPoint)portReservation.LocalEndpoint).Port;
        portReservation.Stop();

        using var listener = new HttpListener();
        listener.Prefixes.Add($"http://127.0.0.1:{port}/");
        listener.Start();

        var contextTask = listener.GetContextAsync();
        using var client = new HttpClient();
        using var request = new HttpRequestMessage(method, $"http://127.0.0.1:{port}{pathAndQuery}");
        if (body.Length > 0)
        {
            request.Content = new StringContent(body, Encoding.UTF8);
            if (contentType is not null)
                request.Content.Headers.ContentType = new MediaTypeHeaderValue(contentType);
        }

        var responseTask = client.SendAsync(request);
        var context = await contextTask.WaitAsync(TimeSpan.FromSeconds(5));
        try
        {
            return await ParameterBinder.BindAsync(context.Request, parameters, routeValues);
        }
        finally
        {
            context.Response.StatusCode = 200;
            context.Response.Close();
            try
            {
                await responseTask;
            }
            catch (HttpRequestException)
            {
            }
        }
    }

    private sealed class EmptyControllerRegistry : IControllerRegistry
    {
        public bool HasRoute(string route)
        {
            return false;
        }

        public bool HasAction(string route, string[] actionSegments)
        {
            return false;
        }

        public bool TryResolve(
            string route,
            string[] actionSegments,
            string verb,
            out ActionDescriptor descriptor,
            out IReadOnlyDictionary<string, string> routeValues)
        {
            descriptor = null!;
            routeValues = new Dictionary<string, string>();
            return false;
        }
    }

    private static class TestActions
    {
        public static void JsonAction(string body)
        {
        }

        public static void RouteAction(int id, bool enabled, CardMode mode)
        {
        }

        public static void FormAction(string username, bool rememberMe)
        {
        }

        public static void InvalidAction(int id)
        {
        }

        public static void GuidAction(Guid id, int? count)
        {
        }

        public static void BooleanAction(bool enabled)
        {
        }

        public static void RequiredAction(int id)
        {
        }

        public static void OptionalAction(int page = 7, int? categoryId = null)
        {
        }
    }

    private sealed class HandlerActions
    {
        public string Success()
        {
            return "handled";
        }

        public string? NullResult()
        {
            return null;
        }

        public void Required(int id)
        {
        }

        public void Fail()
        {
            throw new InvalidOperationException("test failure");
        }

        public void InvalidJson()
        {
            throw new JsonException("bad json");
        }
    }

    private sealed class TestControllerRegistry : IControllerRegistry
    {
        private readonly ActionDescriptor? _descriptor;
        private readonly bool _hasAction;
        private readonly bool _hasRoute;

        public TestControllerRegistry(bool hasRoute, ActionDescriptor? descriptor, bool hasAction = true)
        {
            _hasRoute = hasRoute;
            _descriptor = descriptor;
            _hasAction = hasAction;
        }

        public bool HasRoute(string route)
        {
            return _hasRoute;
        }

        public bool HasAction(string route, string[] actionSegments)
        {
            return _hasRoute && _hasAction;
        }

        public bool TryResolve(string route, string[] actionSegments, string verb,
            out ActionDescriptor descriptor, out IReadOnlyDictionary<string, string> routeValues)
        {
            routeValues = new Dictionary<string, string>();
            if (_descriptor is not null && string.Equals(verb, _descriptor.Verb, StringComparison.OrdinalIgnoreCase))
            {
                descriptor = _descriptor;
                return true;
            }

            descriptor = null!;
            return false;
        }
    }

    private enum CardMode
    {
        Common,
        Rare
    }
}