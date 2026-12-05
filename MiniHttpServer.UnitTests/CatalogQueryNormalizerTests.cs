using ORM;

/// <summary>Нормализация параметров каталога: безопасные значения вместо ошибок.</summary>
[TestClass]
public class CatalogQueryNormalizerTests
{
    private static CatalogRequest Request(
        string? search = null,
        string? category = null,
        string? sort = null,
        string? page = null,
        string? pageSize = null,
        Dictionary<string, string[]>? values = null,
        Dictionary<string, string?>? methods = null)
    {
        return new CatalogRequest
        {
            Search = search,
            Category = category,
            Sort = sort,
            Page = page,
            PageSize = pageSize,
            FilterValues = values ?? new Dictionary<string, string[]>(),
            FilterMethods = methods ?? new Dictionary<string, string?>()
        };
    }

    private static CatalogFilter OnlyFilter(CatalogRequest request)
    {
        return CatalogQueryNormalizer.Normalize(request).Filters.Single();
    }

    // ---------- Значения по умолчанию ----------

    [TestMethod]
    public void Normalize_EmptyRequest_UsesDefaults()
    {
        var query = CatalogQueryNormalizer.Normalize(Request());

        Assert.AreEqual(0, query.SearchTokens.Count);
        Assert.IsNull(query.Category);
        Assert.AreEqual(CatalogSort.NumberAsc, query.Sort);
        Assert.AreEqual(1, query.Page);
        Assert.AreEqual(40, query.PageSize);
        Assert.AreEqual(0, query.Filters.Count);
    }

    [TestMethod]
    public void Normalize_NullRequest_Throws()
    {
        TestAssert.ThrowsException<ArgumentNullException>(() => CatalogQueryNormalizer.Normalize(null!));
    }

    // ---------- Поиск ----------

    [TestMethod]
    public void Normalize_Search_SplitsOnWhitespaceAndLowercases()
    {
        var query = CatalogQueryNormalizer.Normalize(Request("  Rebel   TROOPER\tYavin  "));

        CollectionAssert.AreEqual(new[] { "rebel", "trooper", "yavin" }, query.SearchTokens.ToArray());
    }

    [TestMethod]
    public void Normalize_BlankSearch_HasNoTokens()
    {
        Assert.AreEqual(0, CatalogQueryNormalizer.Normalize(Request("   \t ")).SearchTokens.Count);
        Assert.AreEqual(0, CatalogQueryNormalizer.Normalize(Request("")).SearchTokens.Count);
    }

    [TestMethod]
    public void Normalize_LongSearch_IsLimited()
    {
        var longText = new string('a', 500);
        var tokens = CatalogQueryNormalizer.Normalize(Request(longText)).SearchTokens;
        Assert.AreEqual(CatalogQueryNormalizer.MaxSearchLength, tokens.Single().Length);

        var manyWords = string.Join(' ', Enumerable.Range(0, 30).Select(i => "w" + i % 10));
        var limited = CatalogQueryNormalizer.Normalize(Request(manyWords)).SearchTokens;
        Assert.IsTrue(limited.Count <= CatalogQueryNormalizer.MaxSearchTokens);
    }

    [TestMethod]
    public void Normalize_SearchWithSqlCharacters_IsKeptAsPlainToken()
    {
        var tokens = CatalogQueryNormalizer.Normalize(Request("'; DROP TABLE \"Cards\"; --")).SearchTokens;

        CollectionAssert.AreEqual(new[] { "';", "drop", "table", "\"cards\";", "--" }, tokens.ToArray());
    }

    // ---------- Категория, сортировка, страница ----------

    [TestMethod]
    public void Normalize_Category_IsCaseInsensitiveAndInvalidMeansNone()
    {
        Assert.AreEqual(CatalogCategory.Leaders,
            CatalogQueryNormalizer.Normalize(Request(category: "LEADERS")).Category);
        Assert.AreEqual(CatalogCategory.Bases, CatalogQueryNormalizer.Normalize(Request(category: " bases ")).Category);
        Assert.AreEqual(CatalogCategory.Others, CatalogQueryNormalizer.Normalize(Request(category: "others")).Category);
        Assert.IsNull(CatalogQueryNormalizer.Normalize(Request(category: "units")).Category);
        Assert.IsNull(CatalogQueryNormalizer.Normalize(Request(category: "")).Category);
    }

    [TestMethod]
    public void Normalize_Sort_AcceptsKnownValuesAndFallsBackToNumberAsc()
    {
        Assert.AreEqual(CatalogSort.NumberAsc, CatalogQueryNormalizer.Normalize(Request(sort: "number-asc")).Sort);
        Assert.AreEqual(CatalogSort.NumberDesc, CatalogQueryNormalizer.Normalize(Request(sort: "NUMBER-DESC")).Sort);
        Assert.AreEqual(CatalogSort.NameAsc, CatalogQueryNormalizer.Normalize(Request(sort: "name-asc")).Sort);
        Assert.AreEqual(CatalogSort.NameDesc, CatalogQueryNormalizer.Normalize(Request(sort: "name-desc")).Sort);
        Assert.AreEqual(CatalogSort.NumberAsc,
            CatalogQueryNormalizer.Normalize(Request(sort: "name; DROP TABLE")).Sort);
        Assert.AreEqual(CatalogSort.NumberAsc, CatalogQueryNormalizer.Normalize(Request(sort: "")).Sort);
    }

    [TestMethod]
    public void Normalize_Page_AcceptsPositiveIntegersOnly()
    {
        Assert.AreEqual(3, CatalogQueryNormalizer.Normalize(Request(page: "3")).Page);
        foreach (var bad in new[] { "0", "-1", "abc", "1.5", "", " 2", "+2", "99999999999" })
            Assert.AreEqual(1, CatalogQueryNormalizer.Normalize(Request(page: bad)).Page, $"page='{bad}'");
        Assert.AreEqual(1, CatalogQueryNormalizer.Normalize(Request(page: null)).Page);
    }

    [TestMethod]
    public void Normalize_PageSize_AllowsOnly20_40_60()
    {
        Assert.AreEqual(20, CatalogQueryNormalizer.Normalize(Request(pageSize: "20")).PageSize);
        Assert.AreEqual(40, CatalogQueryNormalizer.Normalize(Request(pageSize: "40")).PageSize);
        Assert.AreEqual(60, CatalogQueryNormalizer.Normalize(Request(pageSize: "60")).PageSize);
        foreach (var bad in new[] { "24", "0", "-20", "100", "abc", "", "20.0" })
            Assert.AreEqual(40, CatalogQueryNormalizer.Normalize(Request(pageSize: bad)).PageSize, $"pageSize='{bad}'");
    }

    // ---------- Фильтры ----------

    [TestMethod]
    public void Normalize_RepeatedValues_AreKeptAsSeparateValues()
    {
        var request = Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Aspect] = new[] { "Vigilance", "Command" },
            [CatalogFilterKeys.Cost] = new[] { "2", "3" }
        });

        var query = CatalogQueryNormalizer.Normalize(request);

        Assert.AreEqual(2, query.Filters.Count);
        CollectionAssert.AreEqual(new[] { "Vigilance", "Command" }, query.Filters[0].Values.ToArray());
        CollectionAssert.AreEqual(new[] { "2", "3" }, query.Filters[1].Values.ToArray());
    }

    [TestMethod]
    public void Normalize_ValueWithComma_IsNotSplit()
    {
        var filter = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Type] = new[] { "Unit, Event & Upgrade", "Leader" }
        }));

        CollectionAssert.AreEqual(new[] { "Unit, Event & Upgrade", "Leader" }, filter.Values.ToArray());
    }

    [TestMethod]
    public void Normalize_EmptyValuesAndUnknownKeys_AreIgnored()
    {
        var query = CatalogQueryNormalizer.Normalize(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Aspect] = new[] { "", "" },
            [CatalogFilterKeys.Rarity] = Array.Empty<string>(),
            ["unknown"] = new[] { "x" }
        }));

        Assert.AreEqual(0, query.Filters.Count);
    }

    [TestMethod]
    public void Normalize_DuplicateValues_AreRemoved()
    {
        var filter = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Aspect] = new[] { "Command", "Command", "Vigilance" }
        }));

        CollectionAssert.AreEqual(new[] { "Command", "Vigilance" }, filter.Values.ToArray());
    }

    [TestMethod]
    public void Normalize_Method_AppliesOnlyToFiltersThatSupportIt()
    {
        var request = Request(
            values: new Dictionary<string, string[]>
            {
                [CatalogFilterKeys.Aspect] = new[] { "A", "B" },
                [CatalogFilterKeys.Trait] = new[] { "T" },
                [CatalogFilterKeys.Type] = new[] { "Leader" }
            },
            methods: new Dictionary<string, string?>
            {
                [CatalogFilterKeys.Aspect] = "AND",
                [CatalogFilterKeys.Trait] = "or",
                [CatalogFilterKeys.Type] = "and"
            });

        var filters = CatalogQueryNormalizer.Normalize(request).Filters.ToDictionary(f => f.Key);

        Assert.IsTrue(filters[CatalogFilterKeys.Aspect].MatchAll);
        Assert.IsFalse(filters[CatalogFilterKeys.Trait].MatchAll);
        Assert.IsFalse(filters[CatalogFilterKeys.Type].MatchAll, "У type нет режима AND.");
    }

    [TestMethod]
    public void Normalize_NumericFilter_KeepsCanonicalIntegersOnly()
    {
        var filter = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Cost] = new[] { "3", "03", "abc", "-1", "2147483648", "1.5", " 4" }
        }));

        CollectionAssert.AreEqual(new[] { "3", "-1" }, filter.Values.ToArray());
        Assert.IsTrue(filter.HasUnmatchableValues);
    }

    [TestMethod]
    public void Normalize_NumericFilterWithOnlyInvalidValues_IsStillSelected()
    {
        var filter = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Hp] = new[] { "abc" }
        }));

        Assert.AreEqual(0, filter.Values.Count);
        Assert.IsTrue(filter.HasUnmatchableValues);
    }

    [TestMethod]
    public void Normalize_TooLongValueAndTooManyValues_AreMarkedUnmatchable()
    {
        var tooLong = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Arena] = new[] { new string('x', CatalogQueryNormalizer.MaxValueLength + 1), "Ground" }
        }));
        CollectionAssert.AreEqual(new[] { "Ground" }, tooLong.Values.ToArray());
        Assert.IsTrue(tooLong.HasUnmatchableValues);

        var many = OnlyFilter(Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Trait] = Enumerable.Range(0, 80).Select(i => "t" + i).ToArray()
        }));
        Assert.AreEqual(CatalogQueryNormalizer.MaxFilterValues, many.Values.Count);
        Assert.IsTrue(many.HasUnmatchableValues);
    }

    [TestMethod]
    public void Normalize_Filters_FollowTheOrderOfFilterKeys()
    {
        var request = Request(values: new Dictionary<string, string[]>
        {
            [CatalogFilterKeys.Rarity] = new[] { "Rare" },
            [CatalogFilterKeys.Aspect] = new[] { "Command" },
            [CatalogFilterKeys.Cost] = new[] { "2" }
        });

        var keys = CatalogQueryNormalizer.Normalize(request).Filters.Select(f => f.Key).ToArray();

        CollectionAssert.AreEqual(
            new[] { CatalogFilterKeys.Aspect, CatalogFilterKeys.Cost, CatalogFilterKeys.Rarity },
            keys);
    }
}