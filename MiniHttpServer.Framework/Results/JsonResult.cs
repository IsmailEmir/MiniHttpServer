using System.Net;
using System.Text.Json;
using System.Text.Json.Serialization;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Http;

namespace MyFirstHttp.Framework.Results;

public class JsonResult : IActionResult
{
    private readonly object? _data;
    private readonly HttpStatusCode _statusCode;

    public JsonResult(object? data, HttpStatusCode statusCode = HttpStatusCode.OK)
    {
        _data = data;
        _statusCode = statusCode;
    }

    public async Task ExecuteAsync(HttpListenerContext context)
    {
        var json = JsonSerializer.Serialize(_data, new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            WriteIndented = true,
            ReferenceHandler = ReferenceHandler.IgnoreCycles
        });

        await HttpResponseWriter.WriteAsync(
            context.Response,
            (int)_statusCode,
            "application/json; charset=utf-8",
            json);
    }
}