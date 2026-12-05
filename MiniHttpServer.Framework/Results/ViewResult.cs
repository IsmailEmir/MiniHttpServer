using System.Net;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;

namespace MyFirstHttp.Framework.Results;

public class ViewResult : IActionResult
{
    private readonly object _model;
    private readonly IViewRenderer _renderer;
    private readonly string _viewPath;

    public ViewResult(IViewRenderer renderer, string viewPath, object model)
    {
        _renderer = renderer;
        _viewPath = viewPath;
        _model = model;
    }

    public async Task ExecuteAsync(HttpListenerContext context)
    {
        string html;
        try
        {
            html = _renderer.RenderFromFile(_viewPath, _model);
        }
        catch (Exception ex)
        {
            Console.Error.WriteLine($"[VIEW RENDER ERROR] {ex}");
            await HttpResponseWriter.WriteAsync(context.Response, 500, "text/plain; charset=utf-8",
                "500 Internal Server Error");
            return;
        }

        await HttpResponseWriter.WriteAsync(context.Response, 200, "text/html; charset=utf-8", html);
    }
}