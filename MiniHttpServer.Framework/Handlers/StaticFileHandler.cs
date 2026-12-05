using System.Net;
using System.Security;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;
using MyFirstHttp.Framework.Utilities;

namespace MyFirstHttp.Framework.Handlers;

public class StaticFileHandler : IRequestHandler
{
    private readonly IRequestHandler _successor;
    private readonly string _wwwrootPath;

    public StaticFileHandler(IRequestHandler successor, string? wwwrootPath = null)
    {
        _successor = successor ?? throw new ArgumentNullException(nameof(successor));
        _wwwrootPath = Path.GetFullPath(wwwrootPath ?? Path.Combine(AppContext.BaseDirectory, "wwwroot"));
    }

    public async Task<bool> HandleAsync(HttpListenerContext context)
    {
        ArgumentNullException.ThrowIfNull(context);

        var path = context.Request.Url?.AbsolutePath ?? "/";

        // Root and index routes are delegated to the configured request-handler chain.
        if (string.IsNullOrEmpty(path) || path == "/")
            return await _successor.HandleAsync(context);

        string decodedPath;
        try
        {
            decodedPath = Uri.UnescapeDataString(path);
        }
        catch (UriFormatException)
        {
            await HttpResponseWriter.WriteAsync(context.Response, 400, "text/plain; charset=utf-8", "400 Bad Request");
            return true;
        }

        var cleanPath = decodedPath.Replace('\\', '/').TrimStart('/');
        string filePath;
        try
        {
            filePath = Path.GetFullPath(Path.Combine(_wwwrootPath, cleanPath));
        }
        catch (Exception ex) when (ex is ArgumentException or NotSupportedException or PathTooLongException)
        {
            await HttpResponseWriter.WriteAsync(context.Response, 400, "text/plain; charset=utf-8", "400 Bad Request");
            return true;
        }

        var rootWithSeparator = _wwwrootPath.EndsWith(Path.DirectorySeparatorChar)
            ? _wwwrootPath
            : _wwwrootPath + Path.DirectorySeparatorChar;
        var comparison = OperatingSystem.IsWindows()
            ? StringComparison.OrdinalIgnoreCase
            : StringComparison.Ordinal;

        if (!filePath.StartsWith(rootWithSeparator, comparison))
            return await _successor.HandleAsync(context);

        if (string.Equals(filePath, Path.Combine(_wwwrootPath, "index.html"), comparison))
            return await _successor.HandleAsync(context);

        var isHead = context.Request.HttpMethod.Equals("HEAD", StringComparison.OrdinalIgnoreCase);
        var isGet = context.Request.HttpMethod.Equals("GET", StringComparison.OrdinalIgnoreCase);

        try
        {
            if (!File.Exists(filePath))
                return await _successor.HandleAsync(context);

            if (!isGet && !isHead)
            {
                context.Response.Headers[HttpResponseHeader.Allow] = "GET, HEAD";
                await HttpResponseWriter.WriteAsync(context.Response, 405, "text/plain; charset=utf-8",
                    "405 Method Not Allowed");
                return true;
            }

            var fileInfo = new FileInfo(filePath);
            var buffer = await File.ReadAllBytesAsync(filePath);
            if (isHead)
            {
                context.Response.StatusCode = 200;
                context.Response.ContentType = MimeTypeChecker.CheckType(fileInfo);
                context.Response.ContentLength64 = buffer.Length;
                try
                {
                    context.Response.Close();
                }
                catch (Exception ex) when (ex is IOException or HttpListenerException or ObjectDisposedException
                                               or InvalidOperationException)
                {
                    LogMessage.PrintLog($"Не удалось завершить HEAD-ответ: {ex.Message}");
                }
            }
            else
            {
                await HttpResponseWriter.WriteAsync(context.Response, 200, MimeTypeChecker.CheckType(fileInfo), buffer);
            }

            return true;
        }
        catch (FileNotFoundException)
        {
            return await _successor.HandleAsync(context);
        }
        catch (DirectoryNotFoundException)
        {
            return await _successor.HandleAsync(context);
        }
        catch (UnauthorizedAccessException ex)
        {
            LogMessage.PrintLog($"Нет доступа к статическому файлу '{filePath}': {ex.Message}");
            await TryWriteErrorAsync(context.Response, 500, "500 Internal Server Error");
            return true;
        }
        catch (SecurityException ex)
        {
            LogMessage.PrintLog($"Ошибка безопасности при чтении статического файла '{filePath}': {ex.Message}");
            await TryWriteErrorAsync(context.Response, 500, "500 Internal Server Error");
            return true;
        }
        catch (IOException ex)
        {
            LogMessage.PrintLog($"Ошибка чтения статического файла '{filePath}': {ex.Message}");
            await TryWriteErrorAsync(context.Response, 500, "500 Internal Server Error");
            return true;
        }
    }

    private static async Task TryWriteErrorAsync(HttpListenerResponse response, int statusCode, string body)
    {
        try
        {
            await HttpResponseWriter.WriteAsync(response, statusCode, "text/plain; charset=utf-8", body);
        }
        catch (Exception ex) when (ex is IOException or HttpListenerException or ObjectDisposedException)
        {
            LogMessage.PrintLog($"Не удалось отправить HTTP-ошибку: {ex.Message}");
        }
    }
}