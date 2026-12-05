using System.Net;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Utilities;

namespace MyFirstHttp.Framework.Http;

public sealed class HttpServer : IDisposable
{
    private readonly IRequestHandler _handlerChain;
    private readonly HttpListener _listener = new();
    private readonly string _prefix;
    private bool _disposed;

    public HttpServer(IRequestHandler handlerChain, string prefix)
    {
        _handlerChain = handlerChain ?? throw new ArgumentNullException(nameof(handlerChain));
        if (string.IsNullOrWhiteSpace(prefix))
            throw new ArgumentException("HTTP prefix must be provided by the host application.", nameof(prefix));
        _prefix = prefix.EndsWith("/", StringComparison.Ordinal) ? prefix : prefix + "/";
    }

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        try
        {
            _listener.Close();
        }
        catch (ObjectDisposedException)
        {
        }
    }

    private void Start()
    {
        if (!_listener.Prefixes.Contains(_prefix, StringComparer.OrdinalIgnoreCase))
            _listener.Prefixes.Add(_prefix);

        _listener.Start();
        LogMessage.PrintLog("Сервер запущен.");
        LogMessage.PrintLog($"Адрес: {_prefix}");
    }

    private async Task GetContextAsync()
    {
        while (_listener.IsListening)
        {
            HttpListenerContext context;
            try
            {
                context = await _listener.GetContextAsync();
            }
            catch (HttpListenerException) when (!_listener.IsListening)
            {
                break;
            }
            catch (ObjectDisposedException) when (_disposed || !_listener.IsListening)
            {
                break;
            }
            catch (Exception ex)
            {
                LogMessage.PrintLog($"Ошибка ожидания HTTP-запроса: {ex}");
                if (!_listener.IsListening)
                    break;
                continue;
            }

            LogMessage.PrintLog($"Получен запрос: {context.Request.HttpMethod} {context.Request.Url?.AbsolutePath}");

            // Controllers currently hold HttpListenerContext on their instances.
            // Keep request execution sequential until controller lifetime is request-scoped.
            try
            {
                var handled = await _handlerChain.HandleAsync(context);
                if (!handled)
                    await HttpResponseWriter.WriteAsync(context.Response, 404, "text/plain; charset=utf-8",
                        "404 Not Found");

                LogMessage.PrintLog(handled ? "Ответ отправлен." : "Маршрут не найден.");
            }
            catch (Exception ex)
            {
                LogMessage.PrintLog($"Необработанная ошибка при обработке запроса: {ex}");
                await TryWriteInternalServerErrorAsync(context.Response);
            }
        }
    }

    private static async Task TryWriteInternalServerErrorAsync(HttpListenerResponse response)
    {
        try
        {
            await HttpResponseWriter.WriteAsync(response, 500, "text/plain; charset=utf-8",
                "500 Internal Server Error");
        }
        catch (Exception ex) when (ex is IOException or HttpListenerException or ObjectDisposedException
                                       or InvalidOperationException)
        {
            LogMessage.PrintLog($"Не удалось отправить ответ 500: {ex.Message}");
            try
            {
                response.Close();
            }
            catch
            {
                /* The connection may already be gone. */
            }
        }
    }

    public void Run()
    {
        ObjectDisposedException.ThrowIf(_disposed, this);

        var exitRequested = false;
        while (!exitRequested)
        {
            if (!_listener.IsListening)
            {
                LogMessage.PrintMenu();
                var command = Console.ReadLine()?.Trim().ToLowerInvariant();
                switch (command)
                {
                    case "start":
                        try
                        {
                            Start();
                        }
                        catch (Exception ex)
                        {
                            LogMessage.PrintLog($"Не удалось запустить сервер: {ex.Message}");
                            continue;
                        }

                        break;
                    case "exit":
                    case "quit":
                        exitRequested = true;
                        continue;
                    case null:
                        // In Docker/service environments stdin is commonly closed.
                        // Start automatically and keep serving instead of exiting immediately.
                        try
                        {
                            Start();
                        }
                        catch (Exception ex)
                        {
                            LogMessage.PrintLog($"Не удалось запустить сервер: {ex.Message}");
                            return;
                        }

                        GetContextAsync().GetAwaiter().GetResult();
                        return;
                    default:
                        Console.WriteLine("Введите start для запуска или exit для выхода.");
                        continue;
                }
            }

            var acceptLoop = GetContextAsync();
            while (_listener.IsListening)
            {
                var command = Console.ReadLine()?.Trim().ToLowerInvariant();
                if (command is "stop" or "exit" or "quit" || command is null)
                {
                    Stop();
                    exitRequested = command is "exit" or "quit" || command is null;
                    break;
                }

                if (command == "start")
                    LogMessage.PrintLog("Сервер уже запущен.");
                else
                    Console.WriteLine("Введите stop для остановки, exit для выхода.");
            }

            acceptLoop.GetAwaiter().GetResult();
        }
    }

    public void Stop()
    {
        if (_listener.IsListening)
        {
            _listener.Stop();
            LogMessage.PrintLog("Сервер остановлен.");
        }
    }
}