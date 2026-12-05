using ORM;

/// <summary>
///     Запросы каталога, которые формирует CatalogSqlBuilder. Проверяются текст SQL и параметры без подключения к БД;
///     результат на реальных данных проверяют интеграционные тесты.
/// </summary>
[TestClass]
public class CatalogSqlBuilderTests
{
    private static CatalogFilter Filter(string key, bool matchAll = false, bool unmatchable = false,
        params string[] values)
    {
        return new CatalogFilter(key, values, matchAll, unmatchable);
    }

    private static CatalogQuery Query(
        IReadOnlyList<CatalogFilter>? filters = null,
        IReadOnlyList<string>? tokens = null,
        CatalogCategory? category = null,
        CatalogSort sort = CatalogSort.NumberAsc,
        int page = 1,
        int pageSize = 40)
    {
        return new CatalogQuery
        {
            Filters = filters ?? Array.Empty<CatalogFilter>(),
            SearchTokens = tokens ?? Array.Empty<string>(),
            Category = category,
            Sort = sort,
            Page = page,
            PageSize = pageSize
        };
    }

    private static int Count(string text, string pattern)
    {
        var count = 0;
        var index = 0;
        while ((index = text.IndexOf(pattern, index, StringComparison.Ordinal)) >= 0)
        {
            count++;
            index += pattern.Length;
        }

        return count;
    }

    private static object[] ParameterValues(BuiltQuery built)
    {
        return built.Parameters.Select(p => p.Value).ToArray();
    }

    // ---------- Подсчёт ----------

    [TestMethod]
    public void CountQuery_ReturnsTotalAndCategoriesInOneAggregate()
    {
        var built = CatalogSqlBuilder.BuildCountQuery(Query()).Build();

        StringAssert.StartsWith(built.Sql, "SELECT COUNT(*) AS \"Total\", COUNT(*) FILTER (WHERE EXISTS (");
        foreach (var alias in new[] { "Total", "Leaders", "Bases", "Others" })
            StringAssert.Contains(built.Sql, $"AS \"{alias}\"");
        StringAssert.EndsWith(built.Sql, "FROM \"Cards\" \"c\" WHERE TRUE");
        Assert.AreEqual(1, Count(built.Sql, "SELECT COUNT(*)"), "Подсчёт - один запрос, а не отдельный на категорию.");
    }

    [TestMethod]
    public void CountQuery_AppliesTheSameConditionsAsThePage()
    {
        var query = Query(
            new[] { Filter(CatalogFilterKeys.Cost, values: new[] { "2", "3" }) },
            new[] { "rebel" },
            CatalogCategory.Others);

        var counts = CatalogSqlBuilder.BuildCountQuery(query).Build();

        // Категория не сужает подсчёт: счётчики вкладок считаются по всем найденным карточкам.
        StringAssert.Contains(counts.Sql, "\"c\".\"Cost\" = ANY(@p");
        StringAssert.Contains(counts.Sql, "strpos(lower(regexp_replace(\"c\".\"Title\"");
        CollectionAssert.Contains(ParameterValues(counts), "rebel");
    }

    // ---------- Фильтры: OR и AND ----------

    [TestMethod]
    public void PageQuery_OrFilter_UsesSingleExistsWithAnyArray()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Aspect, false, values: new[] { "Vigilance", "Command" })
        });

        var built = CatalogSqlBuilder.BuildPageQuery(query, 1).Build();

        Assert.AreEqual(1, Count(built.Sql, "EXISTS (SELECT \"a\".\"Name\" FROM \"CardAspects\" \"ca\""));
        StringAssert.Contains(built.Sql, "\"a\".\"Name\" = ANY(@p");
        Assert.IsTrue(built.Parameters.Any(p =>
            p.Value is string[] values && values.SequenceEqual(new[] { "Vigilance", "Command" })));
    }

    [TestMethod]
    public void PageQuery_AndFilter_UsesExistsPerValue()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Aspect, true, values: new[] { "Vigilance", "Command" })
        });

        var built = CatalogSqlBuilder.BuildPageQuery(query, 1).Build();

        Assert.AreEqual(2, Count(built.Sql, "EXISTS (SELECT \"a\".\"Name\" FROM \"CardAspects\" \"ca\""));
        StringAssert.Contains(built.Sql, "\"a\".\"Name\" = @p");
        CollectionAssert.Contains(ParameterValues(built), "Vigilance");
        CollectionAssert.Contains(ParameterValues(built), "Command");
    }

    [TestMethod]
    public void PageQuery_TraitAndKeywordFilters_UseTheirOwnTables()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Trait, values: new[] { "Rebel" }),
            Filter(CatalogFilterKeys.Keyword, true, values: new[] { "Sentinel", "Raid" })
        });

        var sql = CatalogSqlBuilder.BuildPageQuery(query, 1).Build().Sql;

        StringAssert.Contains(sql, "EXISTS (SELECT \"tr\".\"Name\" FROM \"CardTraits\" \"ctr\"");
        Assert.AreEqual(2, Count(sql, "EXISTS (SELECT \"k\".\"Name\" FROM \"CardKeywords\" \"ck\""));
    }

    [TestMethod]
    public void PageQuery_TypeAndSetFilters_UseAnyOfValuesAndKeepCommas()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Type, values: new[] { "Unit, Event & Upgrade", "Leader" }),
            Filter(CatalogFilterKeys.Set, values: new[] { "Spark of Rebellion" })
        });

        var built = CatalogSqlBuilder.BuildPageQuery(query, 1).Build();

        StringAssert.Contains(built.Sql, "EXISTS (SELECT \"t\".\"Name\" FROM \"CardTypes\" \"ct\"");
        StringAssert.Contains(built.Sql, "EXISTS (SELECT \"e\".\"Name\" FROM \"CardExpansions\" \"ce\"");
        Assert.IsTrue(built.Parameters.Any(p =>
                p.Value is string[] values && values.SequenceEqual(new[] { "Unit, Event & Upgrade", "Leader" })),
            "Значение с запятой должно остаться одним элементом массива.");
    }

    [TestMethod]
    public void PageQuery_NumericFilters_UseIntegerArrays()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Cost, values: new[] { "2", "3" }),
            Filter(CatalogFilterKeys.Hp, values: new[] { "5" }),
            Filter(CatalogFilterKeys.Power, values: new[] { "4" }),
            Filter(CatalogFilterKeys.UpgradeHp, values: new[] { "1" }),
            Filter(CatalogFilterKeys.UpgradePower, values: new[] { "-2" })
        });

        var built = CatalogSqlBuilder.BuildPageQuery(query, 1).Build();

        foreach (var column in new[] { "Cost", "Hp", "Power", "UpgradeHp", "UpgradePower" })
            StringAssert.Contains(built.Sql, $"\"c\".\"{column}\" = ANY(@p");
        Assert.IsTrue(built.Parameters.Any(p => p.Value is int[] v && v.SequenceEqual(new[] { 2, 3 })));
        Assert.IsTrue(built.Parameters.Any(p => p.Value is int[] v && v.SequenceEqual(new[] { -2 })));
    }

    [TestMethod]
    public void PageQuery_ArenaAndRarityFilters_CompareCardColumns()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Arena, values: new[] { "Ground", "Space" }),
            Filter(CatalogFilterKeys.Rarity, values: new[] { "Rare" })
        });

        var sql = CatalogSqlBuilder.BuildPageQuery(query, 1).Build().Sql;

        StringAssert.Contains(sql, "\"c\".\"Arena\" = ANY(@p");
        StringAssert.Contains(sql, "\"c\".\"Rarity\" = ANY(@p");
    }

    [TestMethod]
    public void PageQuery_DifferentFilters_AreCombinedIntoOneWhereWithAnd()
    {
        var query = Query(new[]
        {
            Filter(CatalogFilterKeys.Aspect, values: new[] { "Vigilance" }),
            Filter(CatalogFilterKeys.Cost, values: new[] { "3" }),
            Filter(CatalogFilterKeys.Arena, values: new[] { "Ground" })
        });

        var sql = CatalogSqlBuilder.BuildPageQuery(query, 1).Build().Sql;

        Assert.AreEqual(1, Count(sql, "FROM \"Cards\" \"c\" WHERE (EXISTS ("),
            "Условия объединяются в один WHERE верхнего уровня.");
        StringAssert.Contains(sql, ") AND \"c\".\"Cost\" = ANY(@p");
        StringAssert.Contains(sql, " AND \"c\".\"Arena\" = ANY(@p");
    }

    [TestMethod]
    public void PageQuery_SelectedFilterWithoutUsableValues_ProducesFalse()
    {
        var empty = Query(new[] { Filter(CatalogFilterKeys.Cost, unmatchable: true) });
        var andWithUnmatchable = Query(new[]
        {
            Filter(CatalogFilterKeys.Aspect, true, true, new[] { "Command" })
        });
        var orWithUnmatchable = Query(new[]
        {
            Filter(CatalogFilterKeys.Aspect, false, true, new[] { "Command" })
        });

        StringAssert.Contains(CatalogSqlBuilder.BuildPageQuery(empty, 1).Build().Sql, " WHERE FALSE");
        StringAssert.Contains(CatalogSqlBuilder.BuildPageQuery(andWithUnmatchable, 1).Build().Sql, " WHERE FALSE");
        Assert.IsFalse(CatalogSqlBuilder.BuildPageQuery(orWithUnmatchable, 1).Build().Sql.Contains(" WHERE FALSE"));
    }

    [TestMethod]
    public void PageQuery_UnknownFilterKey_Throws()
    {
        var query = Query(new[] { Filter("hacker", values: new[] { "x" }) });

        TestAssert.ThrowsException<ArgumentException>(() => CatalogSqlBuilder.BuildPageQuery(query, 1));
    }

    // ---------- Поиск ----------

    [TestMethod]
    public void PageQuery_SearchTokens_AreAndedAndSearchTheSameFieldsAsTheClient()
    {
        var query = Query(tokens: new[] { "rebel", "trooper" });

        var built = CatalogSqlBuilder.BuildPageQuery(query, 1).Build();

        Assert.AreEqual(2, Count(built.Sql, "strpos(lower(regexp_replace(\"c\".\"Title\""),
            "Название без тегов - по одному условию на слово.");
        Assert.AreEqual(2, Count(built.Sql, "strpos(lower(coalesce(\"c\".\"Subtitle\""));
        Assert.AreEqual(2, Count(built.Sql, "strpos(lower(\"tr\".\"Name\"), @p"));
        Assert.AreEqual(2, Count(built.Sql, "strpos(lower(\"t\".\"Name\"), @p"));
        Assert.AreEqual(2, Count(built.Sql, "strpos(lower(\"e\".\"Name\"), @p"));
        StringAssert.Contains(built.Sql, ") AND (strpos(lower(regexp_replace(");
        CollectionAssert.Contains(ParameterValues(built), "rebel");
        CollectionAssert.Contains(ParameterValues(built), "trooper");
    }

    [TestMethod]
    public void PageQuery_SearchToken_IsReusedAsOneParameter()
    {
        var built = CatalogSqlBuilder.BuildPageQuery(Query(tokens: new[] { "rebel" }), 1).Build();

        Assert.AreEqual(1, built.Parameters.Count(p => Equals(p.Value, "rebel")));
    }

    [TestMethod]
    public void Queries_NeverPutUserValuesIntoSqlText()
    {
        const string hostile = "'; drop table \"cards\"; --";
        var query = Query(
            new[]
            {
                Filter(CatalogFilterKeys.Aspect, values: new[] { hostile }),
                Filter(CatalogFilterKeys.Arena, values: new[] { hostile }),
                Filter(CatalogFilterKeys.Cost, values: new[] { "3" })
            },
            new[] { hostile });

        foreach (var built in new[]
                 {
                     CatalogSqlBuilder.BuildCountQuery(query).Build(),
                     CatalogSqlBuilder.BuildPageQuery(query, 1).Build()
                 })
        {
            Assert.IsFalse(built.Sql.Contains("drop table"), "Значение попало в текст SQL.");
            Assert.IsFalse(built.Sql.Contains('\''), "В SQL нет строковых литералов: только параметры.");
            CollectionAssert.Contains(ParameterValues(built), hostile);
        }
    }

    // ---------- Категории ----------

    [TestMethod]
    public void PageQuery_WithCategory_AddsCategoryConditionAndWithoutItDoesNot()
    {
        var leaders = CatalogSqlBuilder.BuildPageQuery(Query(category: CatalogCategory.Leaders), 1).Build();
        var bases = CatalogSqlBuilder.BuildPageQuery(Query(category: CatalogCategory.Bases), 1).Build();
        var others = CatalogSqlBuilder.BuildPageQuery(Query(category: CatalogCategory.Others), 1).Build();
        var all = CatalogSqlBuilder.BuildPageQuery(Query(category: null), 1).Build();

        StringAssert.Contains(leaders.Sql, "lower(\"t\".\"Name\") = ANY(@p");
        Assert.IsTrue(leaders.Parameters.Any(p =>
            p.Value is string[] v && v.SequenceEqual(new[] { "leader", "leaders" })));
        Assert.IsTrue(bases.Parameters.Any(p => p.Value is string[] v && v.SequenceEqual(new[] { "base", "bases" })));
        StringAssert.Contains(bases.Sql, "NOT (EXISTS (");
        Assert.AreEqual(2, Count(others.Sql, "NOT (EXISTS ("), "Others = не leader и не base.");
        Assert.IsFalse(all.Sql.Contains("lower(\"t\".\"Name\")"), "Без категории (режим List) условия по типу нет.");
    }

    // ---------- Страница, сортировка, пагинация ----------

    [TestMethod]
    public void PageQuery_SelectsCardColumnsArraysAndSet()
    {
        var sql = CatalogSqlBuilder.BuildPageQuery(Query(), 1).Build().Sql;

        StringAssert.StartsWith(sql, "SELECT \"c\".\"");
        StringAssert.Contains(sql, "\"c\".\"Id\"");
        StringAssert.Contains(sql, "\"c\".\"Title\"");
        StringAssert.Contains(sql, "ARRAY(SELECT \"t\".\"Name\" FROM \"CardTypes\" \"ct\"");
        StringAssert.Contains(sql, "ARRAY(SELECT \"a\".\"Name\" FROM \"CardAspects\" \"ca\"");
        StringAssert.Contains(sql, "ARRAY(SELECT \"k\".\"Name\" FROM \"CardKeywords\" \"ck\"");
        StringAssert.Contains(sql, "ARRAY(SELECT \"tr\".\"Name\" FROM \"CardTraits\" \"ctr\"");
        foreach (var alias in new[] { "Types", "Aspects", "Keywords", "Traits", "Set", "SetCode" })
            StringAssert.Contains(sql, $"AS \"{alias}\"");
        Assert.AreEqual(1, Count(sql, "FROM \"Cards\" \"c\""), "Одна выборка карточек, без дополнительных запросов.");
    }

    [TestMethod]
    public void PageQuery_SortsLikeTheClientUsedTo()
    {
        string OrderBy(CatalogSort sort)
        {
            return CatalogSqlBuilder.BuildPageQuery(Query(sort: sort), 1).Build().Sql;
        }

        var numberAsc = OrderBy(CatalogSort.NumberAsc);
        StringAssert.Contains(numberAsc, "ORDER BY \"c\".\"CardNumber\" ASC, coalesce((SELECT \"e\".\"Code\"");
        StringAssert.Contains(numberAsc, ") ASC, \"c\".\"Id\" ASC LIMIT @p");

        var numberDesc = OrderBy(CatalogSort.NumberDesc);
        StringAssert.Contains(numberDesc, "ORDER BY \"c\".\"CardNumber\" DESC, coalesce((SELECT \"e\".\"Code\"");
        StringAssert.Contains(numberDesc, ") DESC, \"c\".\"Id\" ASC LIMIT @p");

        var nameAsc = OrderBy(CatalogSort.NameAsc);
        StringAssert.Contains(nameAsc, "ORDER BY lower(regexp_replace(\"c\".\"Title\", ");
        StringAssert.Contains(nameAsc, ")) ASC, \"c\".\"CardNumber\" ASC, coalesce(");

        var nameDesc = OrderBy(CatalogSort.NameDesc);
        StringAssert.Contains(nameDesc, "ORDER BY lower(regexp_replace(\"c\".\"Title\", ");
        StringAssert.Contains(nameDesc, ")) DESC, \"c\".\"CardNumber\" ASC, coalesce(");
    }

    [TestMethod]
    public void PageQuery_Pagination_UsesLimitAndOffsetParameters()
    {
        var built = CatalogSqlBuilder.BuildPageQuery(Query(page: 3, pageSize: 20), 3).Build();

        StringAssert.EndsWith(built.Sql,
            " LIMIT @p" + (built.Parameters.Count - 2) + " OFFSET @p" + (built.Parameters.Count - 1));
        Assert.AreEqual(20, built.Parameters[^2].Value);
        Assert.AreEqual(40, built.Parameters[^1].Value);
    }

    [TestMethod]
    public void PageQuery_FirstPage_HasZeroOffset()
    {
        var built = CatalogSqlBuilder.BuildPageQuery(Query(pageSize: 60), 1).Build();

        Assert.AreEqual(60, built.Parameters[^2].Value);
        Assert.AreEqual(0, built.Parameters[^1].Value);
    }

    [TestMethod]
    public void PageQuery_InvalidPage_Throws()
    {
        TestAssert.ThrowsException<ArgumentOutOfRangeException>(() => CatalogSqlBuilder.BuildPageQuery(Query(), 0));
        TestAssert.ThrowsException<ArgumentOutOfRangeException>(() =>
            CatalogSqlBuilder.BuildPageQuery(Query(), int.MaxValue));
        TestAssert.ThrowsException<ArgumentNullException>(() => CatalogSqlBuilder.BuildPageQuery(null!, 1));
        TestAssert.ThrowsException<ArgumentNullException>(() => CatalogSqlBuilder.BuildCountQuery(null!));
    }

    // ---------- Значения фильтров ----------

    [TestMethod]
    public void FacetsQuery_IsOneUnionOfAllTwelveFiltersWithKeyAndTextValue()
    {
        var built = CatalogSqlBuilder.BuildFacetsQuery().Build();

        Assert.AreEqual(11, Count(built.Sql, " UNION ALL "), "12 частей в одном запросе.");
        Assert.AreEqual(12, Count(built.Sql, "SELECT DISTINCT @p"));
        Assert.AreEqual(12, Count(built.Sql, " AS \"Key\""));
        Assert.AreEqual(12, Count(built.Sql, " AS text) AS \"Value\""), "Значения всех типов приводятся к text.");
        StringAssert.Contains(built.Sql, "CAST(\"c\".\"Cost\" AS text)");
        StringAssert.Contains(built.Sql, "\"c\".\"Arena\" <> @p");
        StringAssert.Contains(built.Sql, "\"c\".\"Hp\" IS NOT NULL");

        var keys = built.Parameters.Select(p => p.Value).OfType<string>().Where(v => CatalogFilterKeys.All.Contains(v))
            .ToArray();
        CollectionAssert.AreEquivalent(CatalogFilterKeys.All.ToArray(), keys);
    }
}