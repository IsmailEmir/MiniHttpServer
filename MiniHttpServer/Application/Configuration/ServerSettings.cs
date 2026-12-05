using System.Text.Json;

namespace MiniHttpServer.Configuration;

public class ServerSettings
{
    public ServerSettings(string? settingsPath = null)
    {
        LoadFromJson(settingsPath);
    }

    public Server Server { get; set; } = new();

    private void LoadFromJson(string? settingsPath)
    {
        var path = settingsPath ?? Path.Combine(AppContext.BaseDirectory, "settings.json");

        if (!File.Exists(path))
            return;

        try
        {
            using var doc = JsonDocument.Parse(File.ReadAllText(path));
            var root = doc.RootElement;

            if (root.ValueKind != JsonValueKind.Object)
                return;

            if (root.TryGetProperty("Host", out var host) && host.ValueKind == JsonValueKind.String)
                Server.Host = host.GetString() ?? Server.Host;

            if (root.TryGetProperty("Port", out var port) && port.TryGetInt32(out var portValue))
                Server.Port = portValue;

            if (root.TryGetProperty("Path", out var requestPath) && requestPath.ValueKind == JsonValueKind.String)
                Server.Path = requestPath.GetString() ?? Server.Path;

            if (root.TryGetProperty("ConnectionString", out var cs) && cs.ValueKind == JsonValueKind.String)
                Server.ConnectionString = cs.GetString() ?? string.Empty;

            if (root.TryGetProperty("AdminEmail", out var email) && email.ValueKind == JsonValueKind.String)
                Server.AdminEmail = email.GetString() ?? string.Empty;

            if (root.TryGetProperty("AdminHash", out var hash) && hash.ValueKind == JsonValueKind.String)
                Server.AdminHash = TryDecodeBase64(hash.GetString());

            if (root.TryGetProperty("AdminSalt", out var salt) && salt.ValueKind == JsonValueKind.String)
                Server.AdminSalt = TryDecodeBase64(salt.GetString());

            if (root.TryGetProperty("AdminPasswordIterations", out var iterations) &&
                iterations.TryGetInt32(out var iterationValue))
                Server.AdminPasswordIterations = iterationValue;
        }
        catch (JsonException)
        {
        }
        catch (IOException)
        {
        }
        catch (UnauthorizedAccessException)
        {
        }
    }

    private static byte[]? TryDecodeBase64(string? value)
    {
        if (string.IsNullOrWhiteSpace(value))
            return null;

        try
        {
            var decoded = Convert.FromBase64String(value);
            return decoded.Length > 0 ? decoded : null;
        }
        catch (FormatException)
        {
            return null;
        }
    }
}

public class Server
{
    public string Host { get; set; } = "127.0.0.1";
    public int Port { get; set; } = 8080;
    public string Path { get; set; } = "connection";
    public string ConnectionString { get; set; } = string.Empty;
    public string AdminEmail { get; set; } = string.Empty;
    public byte[]? AdminHash { get; set; }
    public byte[]? AdminSalt { get; set; }
    public int AdminPasswordIterations { get; set; } = 600000;
}