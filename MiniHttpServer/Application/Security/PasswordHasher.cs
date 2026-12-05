using System.Security.Cryptography;

namespace MiniHttpServer.Security;

/// <summary>
///     PBKDF2-HMAC-SHA256 password hasher with 16-byte salt, 600k iterations, 32-byte output.
/// </summary>
public static class PasswordHasher
{
    /// <summary>
    ///     Derives a 32-byte key using PBKDF2-HMAC-SHA256.
    /// </summary>
    /// <param name="password">The password to hash.</param>
    /// <param name="salt">A 16-byte random salt.</param>
    /// <param name="iterations">The number of iterations (minimum 600000).</param>
    /// <returns>32-byte derived key.</returns>
    public static byte[] HashPassword(string password, byte[] salt, int iterations)
    {
        if (string.IsNullOrEmpty(password))
            throw new ArgumentException("Password must not be empty", nameof(password));

        if (salt == null || salt.Length < 16)
            throw new ArgumentException("Salt must be at least 16 bytes", nameof(salt));

        if (iterations < 600000)
            throw new ArgumentException("Iterations must be at least 600000", nameof(iterations));

        return Rfc2898DeriveBytes.Pbkdf2(password, salt, iterations, HashAlgorithmName.SHA256, 32);
    }

    /// <summary>
    ///     Verifies a password against a stored hash using constant-time comparison.
    /// </summary>
    /// <param name="password">The password to verify.</param>
    /// <param name="storedHash">The previously stored 32-byte hash.</param>
    /// <param name="salt">The 16-byte salt used during hashing.</param>
    /// <param name="iterations">The number of iterations used during hashing.</param>
    /// <returns>true if the password matches, false otherwise.</returns>
    public static bool VerifyPassword(string password, byte[] storedHash, byte[] salt, int iterations)
    {
        if (string.IsNullOrEmpty(password))
            return false;

        if (storedHash == null || storedHash.Length != 32)
            return false;

        if (salt == null || salt.Length < 16)
            return false;

        if (iterations < 600000)
            return false;

        var computedHash = HashPassword(password, salt, iterations);
        return CryptographicOperations.FixedTimeEquals(computedHash, storedHash);
    }

    /// <summary>
    ///     Generates a new random 16-byte salt.
    /// </summary>
    /// <returns>16-byte cryptographically random salt.</returns>
    public static byte[] GenerateSalt()
    {
        var salt = new byte[16];
        RandomNumberGenerator.Fill(salt);
        return salt;
    }
}