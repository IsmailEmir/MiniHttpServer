using System.Collections.Specialized;
using System.Net;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Results;

namespace MyFirstHttp.Framework;

public abstract class ControllerBase
{
    public static IViewRenderer? Renderer { get; set; }
    public static string ViewRootPath { get; set; } = Path.Combine(AppContext.BaseDirectory, "wwwroot");

    protected HttpListenerContext Context { get; private set; } = null!;

    public NameValueCollection Headers => Context.Request.Headers;
    public NameValueCollection Query => Context.Request.QueryString;

    internal void SetContext(HttpListenerContext context)
    {
        Context = context;
    }

    protected IActionResult Html(string html)
    {
        return new HtmlResult(html, ViewRootPath);
    }

    protected IActionResult Json(object? data)
    {
        return new JsonResult(data);
    }

    protected IActionResult File(byte[] bytes, string contentType, string fileName)
    {
        return new FileResult(bytes, contentType, fileName);
    }

    protected IActionResult Text(string text, HttpStatusCode statusCode = HttpStatusCode.OK)
    {
        return new TextResult(text, statusCode);
    }

    protected IActionResult View(string viewName, object model)
    {
        var path = Path.Combine(ViewRootPath, "templates", viewName);
        return new ViewResult(Renderer!, path, model);
    }

    /// <summary>
    ///     Рендерит файл из корня wwwroot (например, index.html), а не из wwwroot/templates.
    /// </summary>
    protected IActionResult ViewFromWwwroot(string fileName, object model)
    {
        var path = Path.Combine(ViewRootPath, fileName);
        return new ViewResult(Renderer!, path, model);
    }
}