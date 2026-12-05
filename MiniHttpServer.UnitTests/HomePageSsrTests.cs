using System.Net;
using System.Net.Sockets;
using System.Text.RegularExpressions;
using MiniHttpServer.Controllers;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Handlers;
using MyFirstHttp.Framework.Registry;
using ORM;
using Templater;

/// <summary>
///     Серверный рендеринг главной страницы: приложение явно сопоставляет GET / с cards/index.
///     БД не требуется: репозиторий подменять не нужно, проверяются отдельные звенья цепочки.
/// </summary>
[TestClass]
public class HomePageSsrTests
{
    // ---------- CardTileViewModel ----------

    [TestMethod]
    public void CardTile_StoresPlainTextAndRejectsUnsafeImageSchemes()
    {
        var tile = CardTileViewModel.From(new CardApiDto
        {
            Id = 1234,
            Title = "Han \"Solo\" <b>Cool</b> ${x}",
            Subtitle = "A&B",
            CardImageUrl = "https://img/y.png?a=1&b=\"2\"",
            Types = new[] { "Unit" }
        });

        Assert.AreEqual("1234", tile.Id);
        Assert.AreEqual("Han \"Solo\" Cool ${x}", tile.Name);
        Assert.AreEqual("Han \"Solo\" Cool ${x} - A&B", tile.Alt);
        Assert.AreEqual("https://img/y.png?a=1&b=%222%22", tile.ImageUrl);

        var unsafeImage = CardTileViewModel.From(new CardApiDto
        {
            Id = 9, Title = "Unsafe", CardImageUrl = "javascript:alert(1)"
        });
        Assert.AreEqual(string.Empty, unsafeImage.ImageUrl);
    }

    [TestMethod]
    public void CardTile_PortraitClassOnlyForNonLeaderNonBase()
    {
        string ClassFor(params string[] types)
        {
            return CardTileViewModel.From(new CardApiDto { Id = 1, Title = "T", Types = types }).ImageClass;
        }

        Assert.AreEqual("card__image", ClassFor("Leader"));
        Assert.AreEqual("card__image", ClassFor(" base "));
        Assert.AreEqual("card__image card__image--portrait", ClassFor("Unit"));
        Assert.AreEqual("card__image card__image--portrait", ClassFor());
    }

    // ---------- StaticFileHandler ----------

    [TestMethod]
    public async Task StaticFileHandler_RootAndIndexHtml_AreNotServedAsStaticFiles()
    {
        foreach (var path in new[] { "/", "/index.html" })
        {
            var spy = new SpyHandler();
            var result = await SendThroughHandlerAsync(new StaticFileHandler(spy), HttpMethod.Get, path);

            Assert.AreEqual(1, spy.Calls, $"{path} должен уйти следующему обработчику.");
            Assert.AreEqual(HttpStatusCode.NoContent, result.StatusCode, path);
        }
    }

    [TestMethod]
    public async Task StaticFileHandler_OtherStaticFiles_StillServed()
    {
        var spy = new SpyHandler();
        var result = await SendThroughHandlerAsync(new StaticFileHandler(spy), HttpMethod.Get, "/styles.css");

        Assert.AreEqual(0, spy.Calls);
        Assert.AreEqual(HttpStatusCode.OK, result.StatusCode);
        Assert.IsTrue(result.Body.Length > 0);
    }

    [TestMethod]
    public async Task StaticFileHandler_HeadReturnsHeadersWithoutBody()
    {
        var root = Path.Combine(Path.GetTempPath(), "swu-static-" + Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(root);
        try
        {
            await File.WriteAllTextAsync(Path.Combine(root, "sample.txt"), "hello");
            var spy = new SpyHandler();
            var result =
                await SendThroughHandlerAsync(new StaticFileHandler(spy, root), HttpMethod.Head, "/sample.txt");

            Assert.AreEqual(0, spy.Calls);
            Assert.AreEqual(HttpStatusCode.OK, result.StatusCode);
            Assert.AreEqual(string.Empty, result.Body);
        }
        finally
        {
            Directory.Delete(root, true);
        }
    }

    [TestMethod]
    public async Task StaticFileHandler_TraversalPathIsNotServedFromOutsideRoot()
    {
        var parent = Path.Combine(Path.GetTempPath(), "swu-static-" + Guid.NewGuid().ToString("N"));
        var root = Path.Combine(parent, "wwwroot");
        Directory.CreateDirectory(root);
        try
        {
            await File.WriteAllTextAsync(Path.Combine(parent, "secret.txt"), "secret");
            var spy = new SpyHandler();
            var result =
                await SendThroughHandlerAsync(new StaticFileHandler(spy, root), HttpMethod.Get, "/..%2fsecret.txt");

            Assert.AreEqual(1, spy.Calls);
            Assert.AreEqual(HttpStatusCode.NoContent, result.StatusCode);
            Assert.IsFalse(result.Body.Contains("secret", StringComparison.Ordinal));
        }
        finally
        {
            Directory.Delete(parent, true);
        }
    }

    [TestMethod]
    public async Task StaticFileHandler_PostToStaticFileReturns405()
    {
        var root = Path.Combine(Path.GetTempPath(), "swu-static-" + Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(root);
        try
        {
            await File.WriteAllTextAsync(Path.Combine(root, "sample.txt"), "hello");
            var spy = new SpyHandler();
            var result =
                await SendThroughHandlerAsync(new StaticFileHandler(spy, root), HttpMethod.Post, "/sample.txt");

            Assert.AreEqual(0, spy.Calls);
            Assert.AreEqual(HttpStatusCode.MethodNotAllowed, result.StatusCode);
        }
        finally
        {
            Directory.Delete(root, true);
        }
    }

    // ---------- ControllerHandler: маршрут "/" ----------

    [TestMethod]
    public async Task ControllerHandler_RootPath_ResolvesCardsIndex()
    {
        var method = typeof(HomeActions).GetMethod(nameof(HomeActions.Index))!;
        var registry = new RecordingRegistry(new ActionDescriptor(method, "GET", new HomeActions(), "index"));

        var result = await SendThroughHandlerAsync(
            new ControllerHandler(registry, new NotFoundHandler(), "cards", "index"), HttpMethod.Get, "/");

        Assert.AreEqual("cards", registry.ResolvedRoute);
        CollectionAssert.AreEqual(new[] { "index" }, registry.ResolvedSegments);
        Assert.AreEqual("GET", registry.ResolvedVerb);
        Assert.AreEqual(HttpStatusCode.OK, result.StatusCode);
        Assert.AreEqual("home", result.Body);
    }

    // ---------- Вспомогательное ----------

    private static string IndexPath()
    {
        return Path.Combine(AppContext.BaseDirectory, "wwwroot", "index.html");
    }

    private static void AssertNoTemplateConstructs(string html)
    {
        Assert.IsFalse(html.Contains("$foreach"), "Остался $foreach.");
        Assert.IsFalse(html.Contains("$endfor"), "Остался $endfor.");
        Assert.IsFalse(html.Contains("$if("), "Остался $if(.");
        Assert.IsFalse(html.Contains("${"), "Осталась подстановка ${...}.");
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

    private sealed class SpyHandler : IRequestHandler
    {
        public int Calls { get; private set; }

        public Task<bool> HandleAsync(HttpListenerContext context)
        {
            Calls++;
            context.Response.StatusCode = 204;
            context.Response.Close();
            return Task.FromResult(true);
        }
    }

    private sealed class HomeActions
    {
        public string Index()
        {
            return "home";
        }
    }

    private sealed class RecordingRegistry : IControllerRegistry
    {
        private readonly ActionDescriptor _descriptor;

        public RecordingRegistry(ActionDescriptor descriptor)
        {
            _descriptor = descriptor;
        }

        public string? ResolvedRoute { get; private set; }
        public string[]? ResolvedSegments { get; private set; }
        public string? ResolvedVerb { get; private set; }

        public bool HasRoute(string route)
        {
            return route == "cards";
        }

        public bool HasAction(string route, string[] actionSegments)
        {
            return route == "cards" && actionSegments.SequenceEqual(new[] { "index" });
        }

        public bool TryResolve(string route, string[] actionSegments, string verb,
            out ActionDescriptor descriptor, out IReadOnlyDictionary<string, string> routeValues)
        {
            ResolvedRoute = route;
            ResolvedSegments = actionSegments;
            ResolvedVerb = verb;
            routeValues = new Dictionary<string, string>();
            descriptor = _descriptor;
            return true;
        }
    }
}