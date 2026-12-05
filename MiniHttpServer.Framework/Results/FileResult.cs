using System.Net;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;

namespace MyFirstHttp.Framework.Results;

public class FileResult : IActionResult
{
    private readonly string _contentType;
    private readonly byte[] _fileBytes;
    private readonly string _fileName;

    public FileResult(byte[] fileBytes, string contentType, string fileName)
    {
        _fileBytes = fileBytes ?? throw new ArgumentNullException(nameof(fileBytes));
        _contentType = string.IsNullOrWhiteSpace(contentType)
            ? "application/octet-stream"
            : contentType;
        _fileName = Path.GetFileName(fileName ?? string.Empty);
    }

    public Task ExecuteAsync(HttpListenerContext context)
    {
        var encodedFileName = Uri.EscapeDataString(string.IsNullOrWhiteSpace(_fileName) ? "download" : _fileName);
        context.Response.Headers["Content-Disposition"] = $"attachment; filename*=UTF-8''{encodedFileName}";
        return HttpResponseWriter.WriteAsync(context.Response, 200, _contentType, _fileBytes);
    }
}