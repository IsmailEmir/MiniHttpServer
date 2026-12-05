using MyFirstHttp.Framework.Http;
using ORM;
using Templater;

[TestClass]
public class LibraryBoundaryTests
{
    [TestMethod]
    public void Framework_DoesNotReferenceApplicationOrmOrTemplateEngine()
    {
        var references = typeof(HttpServer).Assembly.GetReferencedAssemblies().Select(a => a.Name)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);
        Assert.IsFalse(references.Contains("MiniHttpServer"));
        Assert.IsFalse(references.Contains("MiniHttpServer.ORM"));
        Assert.IsFalse(references.Contains("MiniHttpServer.HtmlTemplating"));
    }

    [TestMethod]
    public void Orm_DoesNotReferenceApplicationFrameworkOrTemplateEngine()
    {
        var references = typeof(OrmContext).Assembly.GetReferencedAssemblies().Select(a => a.Name)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);
        Assert.IsFalse(references.Contains("MiniHttpServer"));
        Assert.IsFalse(references.Contains("MiniHttpServer.Framework"));
        Assert.IsFalse(references.Contains("MiniHttpServer.HtmlTemplating"));
    }

    [TestMethod]
    public void TemplateEngine_DoesNotReferenceApplicationFrameworkOrOrm()
    {
        var references = typeof(HtmlTemplate).Assembly.GetReferencedAssemblies().Select(a => a.Name)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);
        Assert.IsFalse(references.Contains("MiniHttpServer"));
        Assert.IsFalse(references.Contains("MiniHttpServer.Framework"));
        Assert.IsFalse(references.Contains("MiniHttpServer.ORM"));
    }
}