using MiniHttpServer.Configuration;

[TestClass]
public class ServerSettingsTests
{
    [TestMethod]
    public void Constructor_LoadsBase64AdminHashAndSalt()
    {
        var hash = Enumerable.Range(0, 32).Select(value => (byte)value).ToArray();
        var salt = Enumerable.Range(0, 16).Select(value => (byte)(value + 1)).ToArray();
        var path = WriteSettings($$"""
                                   {
                                     "AdminEmail": "admin@example.com",
                                     "AdminHash": "{{Convert.ToBase64String(hash)}}",
                                     "AdminSalt": "{{Convert.ToBase64String(salt)}}",
                                     "AdminPasswordIterations": 650000
                                   }
                                   """);

        try
        {
            var settings = new ServerSettings(path).Server;

            Assert.IsNotNull(settings.AdminHash);
            Assert.IsNotNull(settings.AdminSalt);
            CollectionAssert.AreEqual(hash, settings.AdminHash!);
            CollectionAssert.AreEqual(salt, settings.AdminSalt!);
            Assert.AreEqual("admin@example.com", settings.AdminEmail);
            Assert.AreEqual(650000, settings.AdminPasswordIterations);
        }
        finally
        {
            File.Delete(path);
        }
    }

    [TestMethod]
    public void Constructor_LeavesInvalidOrEmptySecretsUnset()
    {
        var path = WriteSettings("""
                                 {
                                   "AdminHash": "not-base64",
                                   "AdminSalt": "",
                                   "AdminPasswordIterations": 600000
                                 }
                                 """);

        try
        {
            var settings = new ServerSettings(path).Server;

            Assert.IsNull(settings.AdminHash);
            Assert.IsNull(settings.AdminSalt);
        }
        finally
        {
            File.Delete(path);
        }
    }

    [TestMethod]
    public void Constructor_UsesSafeDefaultsWhenFileIsMissing()
    {
        var path = Path.Combine(Path.GetTempPath(), Guid.NewGuid().ToString("N") + ".json");

        var settings = new ServerSettings(path).Server;

        Assert.IsNull(settings.AdminHash);
        Assert.IsNull(settings.AdminSalt);
        Assert.AreEqual(600000, settings.AdminPasswordIterations);
    }

    private static string WriteSettings(string json)
    {
        var path = Path.Combine(Path.GetTempPath(), Guid.NewGuid().ToString("N") + ".json");
        File.WriteAllText(path, json);
        return path;
    }
}