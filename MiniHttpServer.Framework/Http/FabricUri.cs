namespace MyFirstHttp.Framework.Http;

/// <summary>Builds an HttpListener prefix from host application settings.</summary>
public static class FabricUri
{
    public static string CreateUri(string host, int port)
    {
        if (string.IsNullOrWhiteSpace(host))
            throw new ArgumentException("HTTP host must be provided.", nameof(host));
        if (port is < 1 or > 65535)
            throw new ArgumentOutOfRangeException(nameof(port), "HTTP port must be between 1 and 65535.");

        if (host is "*" or "+")
            return $"http://{host}:{port}/";

        var builder = new UriBuilder("http", host, port);
        return builder.Uri.AbsoluteUri;
    }
}