using System.Net;
using System.Security;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;
using MyFirstHttp.Framework.Utilities;

namespace MyFirstHttp.Framework.Handlers;

public class NotFoundHandler : IRequestHandler
{
    private readonly string _notFoundPath;

    public NotFoundHandler(string? wwwrootPath = null)
    {
        _notFoundPath = Path.Combine(
            Path.GetFullPath(wwwrootPath ?? Path.Combine(AppContext.BaseDirectory, "wwwroot")),
            "404.html");
    }

    public async Task<bool> HandleAsync(HttpListenerContext context)
    {
        try
        {
            if (File.Exists(_notFoundPath))
            {
                var fileInfo = new FileInfo(_notFoundPath);
                var buffer = await File.ReadAllBytesAsync(_notFoundPath);
                await HttpResponseWriter.WriteAsync(context.Response, 404, MimeTypeChecker.CheckType(fileInfo), buffer);
                return true;
            }
        }
        catch (Exception ex) when (ex is IOException or UnauthorizedAccessException or SecurityException)
        {
            LogMessage.PrintLog($"Не удалось прочитать страницу 404: {ex.Message}");
        }

        await HttpResponseWriter.WriteAsync(context.Response, 404, "text/html; charset=utf-8",
            "<h1>404 Not Found</h1>");
        return true;
    }
}