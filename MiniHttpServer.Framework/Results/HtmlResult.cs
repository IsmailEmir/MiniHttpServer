using System.Net;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;

namespace MyFirstHttp.Framework.Results;

public class HtmlResult : IActionResult
{
    private readonly string _data;
    private readonly string _wwwrootPath;

    public HtmlResult(string data, string? wwwrootPath = null)
    {
        _data = data ?? throw new ArgumentNullException(nameof(data));
        _wwwrootPath = Path.GetFullPath(wwwrootPath ?? Path.Combine(AppContext.BaseDirectory, "wwwroot"));
    }

    public async Task ExecuteAsync(HttpListenerContext context)
    {
        if (_data.TrimStart().StartsWith("<", StringComparison.Ordinal))
        {
            await HttpResponseWriter.WriteAsync(
                context.Response,
                200,
                "text/html; charset=utf-8",
                _data);
            return;
        }

        var filePath = Path.GetFullPath(Path.Combine(_wwwrootPath, _data));
        var rootWithSeparator = _wwwrootPath.EndsWith(Path.DirectorySeparatorChar)
            ? _wwwrootPath
            : _wwwrootPath + Path.DirectorySeparatorChar;
        var comparison = OperatingSystem.IsWindows()
            ? StringComparison.OrdinalIgnoreCase
            : StringComparison.Ordinal;
        if (!filePath.StartsWith(rootWithSeparator, comparison))
        {
            await HttpResponseWriter.WriteAsync(context.Response, 400, "text/plain; charset=utf-8", "400 Bad Request");
            return;
        }

        if (File.Exists(filePath))
        {
            var htmlContent = await File.ReadAllTextAsync(filePath);

            await HttpResponseWriter.WriteAsync(
                context.Response,
                200,
                "text/html; charset=utf-8",
                htmlContent);
        }
        else
        {
            await HttpResponseWriter.WriteAsync(
                context.Response,
                404,
                "text/plain; charset=utf-8",
                "404 File Not Found");
        }
    }
}