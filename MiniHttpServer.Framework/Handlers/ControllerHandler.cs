using System.Net;
using System.Reflection;
using System.Text.Json;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;

namespace MyFirstHttp.Framework.Handlers;

public class ControllerHandler : IRequestHandler
{
    private readonly string? _defaultActionRoute;
    private readonly string? _defaultControllerRoute;
    private readonly IControllerRegistry _registry;
    private readonly IRequestHandler _successor;

    public ControllerHandler(
        IControllerRegistry registry,
        IRequestHandler successor,
        string? defaultControllerRoute = null,
        string? defaultActionRoute = null)
    {
        _registry = registry ?? throw new ArgumentNullException(nameof(registry));
        _successor = successor ?? throw new ArgumentNullException(nameof(successor));
        var hasDefaultController = !string.IsNullOrWhiteSpace(defaultControllerRoute);
        var hasDefaultAction = !string.IsNullOrWhiteSpace(defaultActionRoute);
        if (hasDefaultController != hasDefaultAction)
            throw new ArgumentException(
                "Default controller and action routes must either both be set or both be empty.");

        _defaultControllerRoute = hasDefaultController ? defaultControllerRoute!.Trim().Trim('/') : null;
        _defaultActionRoute = hasDefaultAction ? defaultActionRoute!.Trim().Trim('/') : null;
    }

    public async Task<bool> HandleAsync(HttpListenerContext context)
    {
        var path = context.Request.Url?.AbsolutePath.Trim('/') ?? "/";
        var httpMethod = context.Request.HttpMethod.ToUpperInvariant();
        var response = context.Response;

        try
        {
            Console.WriteLine($"[ControllerHandler] Path: {path}, Method: {httpMethod}");

            var pathParts = path.Split('/', StringSplitOptions.RemoveEmptyEntries);
            var controllerRoute = pathParts.Length > 0 ? pathParts[0] : "";
            var actionSegments = pathParts.Skip(1).ToArray();

            // The host application may map the root URL to one of its own controller actions.
            if (pathParts.Length == 0 && _defaultControllerRoute is not null)
            {
                controllerRoute = _defaultControllerRoute;
                actionSegments = _defaultActionRoute!.Split('/', StringSplitOptions.RemoveEmptyEntries);
            }

            if (!_registry.HasRoute(controllerRoute)) return await _successor.HandleAsync(context);

            if (!_registry.TryResolve(controllerRoute, actionSegments, httpMethod, out var descriptor,
                    out var routeValues))
            {
                if (_registry.HasAction(controllerRoute, actionSegments))
                {
                    await HttpResponseWriter.WriteAsync(response, 405, "text/plain; charset=utf-8",
                        "405 Method Not Allowed");
                    return true;
                }

                return await _successor.HandleAsync(context);
            }

            if (descriptor.Controller is ControllerBase baseController) baseController.SetContext(context);

            var args = await ParameterBinder.BindAsync(context.Request, descriptor.Parameters, routeValues);
            var result = descriptor.Method.Invoke(descriptor.Controller, args);

            if (result is Task task)
            {
                await task;
                var resultProperty = task.GetType().GetProperty("Result");
                result = resultProperty?.GetValue(task);
            }

            if (result is IActionResult actionResult)
            {
                await actionResult.ExecuteAsync(context);
                return true;
            }

            await HttpResponseWriter.WriteAsync(response, 200, "text/plain; charset=utf-8", result?.ToString() ?? "OK");
            return true;
        }
        catch (ParameterBindingException ex)
        {
            await TryWriteErrorAsync(response, 400, ex.Message);
            return true;
        }
        catch (JsonException)
        {
            await TryWriteErrorAsync(response, 400, "Некорректный JSON в теле запроса.");
            return true;
        }
        catch (TargetInvocationException ex) when (ex.InnerException is JsonException)
        {
            await TryWriteErrorAsync(response, 400, "Некорректный JSON в теле запроса.");
            return true;
        }
        catch (InvalidCastException)
        {
            await TryWriteErrorAsync(response, 400, "400 Bad Request");
            return true;
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR IN ControllerHandler.cs] {ex}");
            await TryWriteErrorAsync(response, 500, "500 Internal Server Error");
            return true;
        }
    }

    private static async Task TryWriteErrorAsync(HttpListenerResponse response, int statusCode, string body)
    {
        try
        {
            await HttpResponseWriter.WriteAsync(response, statusCode, "text/plain; charset=utf-8", body);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR WHILE WRITING RESPONSE] {ex.Message}");
        }
    }
}