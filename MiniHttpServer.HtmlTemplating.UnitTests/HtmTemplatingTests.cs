using Templater;

[TestClass]
public class HtmlTemplatingTests
{
    private readonly HtmlTemplate _renderer = new();

    [TestMethod]
    public void RenderFromString_WithVariable_SubstitutesValue()
    {
        var result = _renderer.RenderFromString("Hello, ${Name}!", new { Name = "John" });

        Assert.AreEqual("Hello, John!", result);
    }

    [TestMethod]
    public void RenderFromString_WithMissingVariable_ReplacesWithEmptyString()
    {
        var result = _renderer.RenderFromString("Before${Unknown}After", new { Name = "John" });

        Assert.AreEqual("BeforeAfter", result);
    }

    [TestMethod]
    public void RenderFromString_WithTrueIfCondition_RendersContent()
    {
        var result = _renderer.RenderFromString(
            "$if(Count > 0)Content$endif",
            new { Count = 5 });

        Assert.AreEqual("Content", result);
    }

    [TestMethod]
    public void RenderFromString_WithFalseIfCondition_DoesNotRenderContent()
    {
        var result = _renderer.RenderFromString(
            "$if(Count > 0)Visible$else Hidden$endif",
            new { Count = 0 });

        Assert.AreEqual(" Hidden", result);
    }

    [TestMethod]
    public void RenderFromString_WithForeachLoop_RendersEveryItem()
    {
        var result = _renderer.RenderFromString(
            "$foreach(Item in Items)${Item}$endfor",
            new { Items = new[] { "A", "B", "C" } });

        Assert.AreEqual("ABC", result);
    }

    [TestMethod]
    public void RenderFromString_WithEmptyCollection_RendersNothingForLoop()
    {
        var result = _renderer.RenderFromString(
            "Start$foreach(Item in Items)${Item}$endfor-End",
            new { Items = Array.Empty<string>() });

        Assert.AreEqual("Start-End", result);
    }

    [TestMethod]
    public void RenderFromString_WithNestedProperty_SubstitutesValue()
    {
        var result = _renderer.RenderFromString(
            "${Owner.Name}",
            new { Owner = new { Name = "Alice" } });

        Assert.AreEqual("Alice", result);
    }

    [TestMethod]
    public void RenderFromString_WithBooleanCondition_RendersOnlyWhenTrue()
    {
        var visible = _renderer.RenderFromString("$if(IsAdmin)admin$else user$endif", new { IsAdmin = true });
        var hidden = _renderer.RenderFromString("$if(IsAdmin)admin$else user$endif", new { IsAdmin = false });

        Assert.AreEqual("admin", visible);
        Assert.AreEqual(" user", hidden);
    }

    [TestMethod]
    public void RenderFromString_WithEqualityCondition_RendersMatchingBranch()
    {
        var result = _renderer.RenderFromString("$if(Status == 2)active$else other$endif", new { Status = 2 });

        Assert.AreEqual("active", result);
    }

    [TestMethod]
    public void RenderFromString_WithObjectCollection_ResolvesLoopItemProperties()
    {
        var result = _renderer.RenderFromString(
            "$foreach(Card in Cards)${Card.Name};$endfor",
            new { Cards = new[] { new { Name = "Alpha" }, new { Name = "Beta" } } });

        Assert.AreEqual("Alpha;Beta;", result);
    }


    [TestMethod]
    public void RenderFromString_WithNestedIfBlocks_EvaluatesEachCondition()
    {
        var visible = _renderer.RenderFromString(
            "$if(IsAdmin)A$if(IsActive)B$else C$endif$else D$endif",
            new { IsAdmin = true, IsActive = false });
        var hidden = _renderer.RenderFromString(
            "$if(IsAdmin)A$if(IsActive)B$else C$endif$else D$endif",
            new { IsAdmin = false, IsActive = true });

        Assert.AreEqual("A C", visible);
        Assert.AreEqual(" D", hidden);
    }

    [TestMethod]
    public void RenderFromString_WithNestedForeach_PreservesOuterAndInnerScope()
    {
        var model = new
        {
            Groups = new[]
            {
                new { Name = "A", Items = new[] { "1", "2" } },
                new { Name = "B", Items = new[] { "3" } }
            }
        };

        var result = _renderer.RenderFromString(
            "$foreach(Group in Groups)${Group.Name}:$foreach(Item in Group.Items)${Group.Name}${Item};$endfor|$endfor",
            model);

        Assert.AreEqual("A:A1;A2;|B:B3;|", result);
    }

    [TestMethod]
    public void RenderFromString_WithConditionInsideNestedForeach_UsesInnerItemScope()
    {
        var model = new
        {
            Groups = new[]
            {
                new { Items = new[] { new { Name = "keep", Visible = true }, new { Name = "skip", Visible = false } } }
            }
        };

        var result = _renderer.RenderFromString(
            "$foreach(Group in Groups)$foreach(Item in Group.Items)$if(Item.Visible)${Item.Name};$endif$endfor$endfor",
            model);

        Assert.AreEqual("keep;", result);
    }

    [TestMethod]
    public void RenderFromString_DoesNotReinterpretInsertedValuesAsTemplateCode()
    {
        var result = _renderer.RenderFromString(
            "${Value}",
            new { Value = "$if(IsAdmin)injected$endif ${Missing}" });

        Assert.AreEqual("$if(IsAdmin)injected$endif ${Missing}", result);
    }

    [TestMethod]
    public void RenderFromString_WithNullModel_ReturnsTemplateUnchanged()
    {
        const string template = "Hello ${Name}";

        var result = _renderer.RenderFromString(template, null!);

        Assert.AreEqual(template, result);
    }

    [TestMethod]
    public void RenderFromString_HtmlEncodesOrdinaryValues()
    {
        var result = _renderer.RenderFromString(
            "<p title=\"${Value}\">${Value}</p>",
            new { Value = "<script>alert(1)</script> & \"quoted\"" });

        Assert.AreEqual(
            "<p title=\"&lt;script&gt;alert(1)&lt;/script&gt; &amp; &quot;quoted&quot;\">&lt;script&gt;alert(1)&lt;/script&gt; &amp; &quot;quoted&quot;</p>",
            result);
    }

    [TestMethod]
    public void RenderFromString_AllowsOnlyExplicitHtmlSafeStringToRemainRaw()
    {
        var result = _renderer.RenderFromString(
            "<div>${Content}</div>",
            new { Content = new HtmlSafeString("<strong>trusted</strong>") });

        Assert.AreEqual("<div><strong>trusted</strong></div>", result);
    }

    [TestMethod]
    public void RenderFromString_HtmlEncodesScalarModelValues()
    {
        var result = _renderer.RenderFromString("<p>${Value}</p>", "<img src=x onerror=alert(1)>");

        Assert.AreEqual("<p>&lt;img src=x onerror=alert(1)&gt;</p>", result);
    }
}