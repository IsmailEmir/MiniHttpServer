using System.Security.Cryptography;

namespace MiniHttpServer.Security;

public static class AdminSession
{
    private static readonly object LockObject = new();
    private static string? _token;
    private static DateTimeOffset _expiresAt;

    public static string Create(TimeSpan? lifetime = null)
    {
        var sessionLifetime = lifetime ?? TimeSpan.FromHours(8);
        if (sessionLifetime <= TimeSpan.Zero)
            throw new ArgumentOutOfRangeException(nameof(lifetime), "Session lifetime must be positive.");

        // Hex avoids characters that require special handling in a cookie value.
        var token = Convert.ToHexString(RandomNumberGenerator.GetBytes(32));

        lock (LockObject)
        {
            _token = token;
            _expiresAt = DateTimeOffset.UtcNow.Add(sessionLifetime);
        }

        return token;
    }

    public static bool IsAuthenticated(string? token)
    {
        if (string.IsNullOrEmpty(token) || token.Length != 64)
            return false;

        lock (LockObject)
        {
            if (_token is null)
                return false;

            if (DateTimeOffset.UtcNow >= _expiresAt)
            {
                _token = null;
                _expiresAt = default;
                return false;
            }

            var expected = Convert.FromHexString(_token);
            byte[] supplied;
            try
            {
                supplied = Convert.FromHexString(token);
            }
            catch (FormatException)
            {
                return false;
            }

            return supplied.Length == expected.Length &&
                   CryptographicOperations.FixedTimeEquals(expected, supplied);
        }
    }

    public static void Invalidate()
    {
        lock (LockObject)
        {
            _token = null;
            _expiresAt = default;
        }
    }
}