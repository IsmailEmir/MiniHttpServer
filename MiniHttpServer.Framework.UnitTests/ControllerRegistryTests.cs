using MyFirstHttp.Framework.Attributes;
using MyFirstHttp.Framework.Registry;

[TestClass]
public class ControllerRegistryTests
{
    [TestMethod]
    public void Build_ScansTheAssemblyProvidedByTheHostApplication()
    {
        var registry = new ControllerRegistry();
        registry.Build(typeof(RegistryProbeController).Assembly);

        Assert.IsTrue(registry.HasRoute("registry-probe"));
        Assert.IsTrue(registry.HasAction("registry-probe", new[] { "ping" }));
    }
}

[Controller("registry-probe")]
public sealed class RegistryProbeController
{
    [HttpGet("ping")]
    public string Ping()
    {
        return "pong";
    }
}