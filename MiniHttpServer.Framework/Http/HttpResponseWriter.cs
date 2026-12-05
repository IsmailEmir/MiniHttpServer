using System.Net;
using System.Text;

namespace MyFirstHttp.Framework.Http;

public static class HttpResponseWriter
{
    public static Task WriteAsync(
        HttpListenerResponse response,
        int statusCode,
        string contentType,
        string body)
    {
        ArgumentNullException.ThrowIfNull(body);
        return WriteAsync(response, statusCode, contentType, Encoding.UTF8.GetBytes(body));
    }

    public static async Task WriteAsync(
        HttpListenerResponse response,
        int statusCode,
        string contentType,
        byte[] buffer)
    {
        ArgumentNullException.ThrowIfNull(response);
        ArgumentNullException.ThrowIfNull(contentType);
        ArgumentNullException.ThrowIfNull(buffer);

        try
        {
            response.StatusCode = statusCode;
            response.ContentType = contentType;
            response.ContentLength64 = buffer.Length;
            await response.OutputStream.WriteAsync(buffer);
            await response.OutputStream.FlushAsync();
        }
        finally
        {
            // Every response must be completed even when the client disconnects
            // or writing to the output stream fails.
            try
            {
                response.Close();
            }
            catch (ObjectDisposedException)
            {
                // The response was already closed by the host/client.
            }
            catch (HttpListenerException)
            {
                // The client may have disconnected while the response was written.
            }
            catch (IOException)
            {
                // Closing an already broken output stream is best-effort.
            }
            catch (InvalidOperationException)
            {
                // The response may already have been completed by another layer.
            }
        }
    }
}