using MiniHttpServer.Security;

[TestClass]
public class AdminSessionTests
{
    [TestCleanup]
    public void Cleanup()
    {
        AdminSession.Invalidate();
    }

    [TestMethod]
    public void Create_ReturnsRandomTokenThatAuthenticates()
    {
        var token = AdminSession.Create();

        Assert.AreEqual(64, token.Length);
        Assert.IsTrue(AdminSession.IsAuthenticated(token));
    }

    [TestMethod]
    public void IsAuthenticated_RejectsWrongOrMalformedToken()
    {
        var token = AdminSession.Create();

        Assert.IsFalse(AdminSession.IsAuthenticated("wrong-token"));
        Assert.IsFalse(AdminSession.IsAuthenticated("not-hex-!"));
        Assert.IsTrue(AdminSession.IsAuthenticated(token));
    }

    [TestMethod]
    public void Invalidate_RevokesCurrentToken()
    {
        var token = AdminSession.Create();

        AdminSession.Invalidate();

        Assert.IsFalse(AdminSession.IsAuthenticated(token));
    }

    [TestMethod]
    public async Task IsAuthenticated_RejectsExpiredToken()
    {
        var token = AdminSession.Create(TimeSpan.FromMilliseconds(10));
        await Task.Delay(50);

        Assert.IsFalse(AdminSession.IsAuthenticated(token));
    }
}