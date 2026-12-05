using NpgsqlTypes;
using ORM;
using Type = ORM.Type;

/// <summary>
///     Тесты построителя SQL (SelectQuery): текст запроса и параметры проверяются без подключения к БД.
///     В ожидаемых строках одинарная кавычка заменяет двойную (см. Sql()), чтобы не экранировать идентификаторы.
/// </summary>
[TestClass]
public class SelectQueryTests
{
    private const string UnreachableConnectionString =
        "Host=127.0.0.1;Port=5432;Database=unused;Username=unused;Password=unused;Timeout=1";

    private static string Sql(string withSingleQuotes)
    {
        return withSingleQuotes.Replace('\'', '"');
    }

    // ---------- WHERE, AND, OR, ORDER BY, LIMIT/OFFSET ----------

    [TestMethod]
    public void Build_WhereAndOrderByLimitOffset_ProducesParameterizedSql()
    {
        var query = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Select(Expr.Col<Card>("c", x => x.Title))
            .Where(Condition.And(
                Condition.In(Expr.Col<Card>("c", x => x.Cost), new[] { 2, 3 }),
                Condition.Compare(
                    Expr.Strpos(Expr.Lower(Expr.Col<Card>("c", x => x.Title)), Expr.Param("rebel")),
                    CompareOperator.GreaterThan,
                    Expr.Param(0))))
            .OrderBy(Expr.Col<Card>("c", x => x.CardNumber))
            .Limit(20)
            .Offset(40);

        var built = query.Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id', 'c'.'Title' FROM 'Cards' 'c' " +
                "WHERE ('c'.'Cost' = ANY(@p0) AND strpos(lower('c'.'Title'), @p1) > @p2) " +
                "ORDER BY 'c'.'CardNumber' ASC LIMIT @p3 OFFSET @p4"),
            built.Sql);
        Assert.AreEqual(5, built.Parameters.Count);
        CollectionAssert.AreEqual(new[] { 2, 3 }, (int[])built.Parameters[0].Value);
        Assert.AreEqual(NpgsqlDbType.Array | NpgsqlDbType.Integer, built.Parameters[0].DbType);
        Assert.AreEqual("rebel", built.Parameters[1].Value);
        Assert.AreEqual(NpgsqlDbType.Text, built.Parameters[1].DbType);
        Assert.AreEqual(0, built.Parameters[2].Value);
        Assert.AreEqual(20, built.Parameters[3].Value);
        Assert.AreEqual(40, built.Parameters[4].Value);
    }

    [TestMethod]
    public void Build_OrNotAndNullChecks_ProducesExpectedGroups()
    {
        var query = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Where(Condition.Or(
                Condition.IsNull(Expr.Col<Card>("c", x => x.Arena)),
                Condition.Not(Condition.Equal(Expr.Col<Card>("c", x => x.Rarity), Expr.Param("Common")))));

        var built = query.Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE ('c'.'Arena' IS NULL OR NOT ('c'.'Rarity' = @p0))"),
            built.Sql);
        Assert.AreEqual("Common", built.Parameters.Single().Value);
    }

    [TestMethod]
    public void Build_MultipleWhereCalls_AreCombinedWithAnd()
    {
        var query = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Where(Condition.IsNotNull(Expr.Col<Card>("c", x => x.Cost)))
            .Where(Condition.Compare(Expr.Col<Card>("c", x => x.Cost), CompareOperator.LessThanOrEqual, Expr.Param(4)));

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE ('c'.'Cost' IS NOT NULL AND 'c'.'Cost' <= @p0)"),
            query.Build().Sql);
    }

    [TestMethod]
    public void Build_EmptyGroupsAndEmptyInList_ProduceConstants()
    {
        string WhereOf(Condition condition)
        {
            return SelectQuery.From<Card>("c").Select(Expr.Col<Card>("c", x => x.Id)).Where(condition).Build().Sql;
        }

        Assert.AreEqual(Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE TRUE"), WhereOf(Condition.And()));
        Assert.AreEqual(Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE FALSE"), WhereOf(Condition.Or()));
        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE FALSE"),
            WhereOf(Condition.In(Expr.Col<Card>("c", x => x.Arena), Array.Empty<string>())));
        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE FALSE"),
            WhereOf(Condition.In(Expr.Col<Card>("c", x => x.Cost), Array.Empty<int>())));
        Assert.AreEqual(Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE TRUE"), WhereOf(Condition.True));
    }

    [TestMethod]
    public void Build_NoWhere_OmitsWhereClauseAndDescendingOrder()
    {
        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .OrderBy(Expr.Col<Card>("c", x => x.CardNumber), SortDirection.Descending)
            .OrderBy(Expr.Col<Card>("c", x => x.Id))
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' ORDER BY 'c'.'CardNumber' DESC, 'c'.'Id' ASC"),
            built.Sql);
        Assert.AreEqual(0, built.Parameters.Count);
    }

    // ---------- JOIN, EXISTS ----------

    [TestMethod]
    public void Build_ExistsWithJoin_ProducesCorrelatedSubquery()
    {
        var aspectsOfCard = SelectQuery.From<CardAspect>("ca")
            .Select(Expr.Col<CardAspect>("ca", x => x.CardId))
            .Join<Aspect>(JoinKind.Inner, "a", Condition.Equal(
                Expr.Col<Aspect>("a", x => x.Id),
                Expr.Col<CardAspect>("ca", x => x.AspectId)))
            .Where(Condition.Equal(Expr.Col<CardAspect>("ca", x => x.CardId), Expr.Col<Card>("c", x => x.Id)))
            .Where(Condition.In(Expr.Col<Aspect>("a", x => x.Name), new[] { "Vigilance", "Command" }));

        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Where(Condition.Exists(aspectsOfCard))
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE EXISTS (SELECT 'ca'.'CardId' FROM 'CardAspects' 'ca' " +
                "INNER JOIN 'Aspects' 'a' ON 'a'.'Id' = 'ca'.'AspectId' " +
                "WHERE ('ca'.'CardId' = 'c'.'Id' AND 'a'.'Name' = ANY(@p0)))"),
            built.Sql);
        CollectionAssert.AreEqual(new[] { "Vigilance", "Command" }, (string[])built.Parameters.Single().Value);
        Assert.AreEqual(NpgsqlDbType.Array | NpgsqlDbType.Text, built.Parameters.Single().DbType);
    }

    [TestMethod]
    public void Build_LeftJoin_UsesLeftJoinKeyword()
    {
        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Join<CardExpansion>(JoinKind.Left, "ce", Condition.Equal(
                Expr.Col<CardExpansion>("ce", x => x.CardId),
                Expr.Col<Card>("c", x => x.Id)))
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' LEFT JOIN 'CardExpansions' 'ce' ON 'ce'.'CardId' = 'c'.'Id'"),
            built.Sql);
    }

    // ---------- COUNT, подзапросы, DISTINCT, UNION ALL ----------

    [TestMethod]
    public void Build_CountAndCountFilter_ProducesAggregates()
    {
        var built = SelectQuery.From<Card>("c")
            .Select(Expr.CountAll(), "Total")
            .Select(Expr.CountAll(Condition.Compare(
                Expr.Col<Card>("c", x => x.Cost), CompareOperator.GreaterThanOrEqual, Expr.Param(3))), "Expensive")
            .Build();

        Assert.AreEqual(
            Sql(
                "SELECT COUNT(*) AS 'Total', COUNT(*) FILTER (WHERE 'c'.'Cost' >= @p0) AS 'Expensive' FROM 'Cards' 'c'"),
            built.Sql);
        Assert.AreEqual(3, built.Parameters.Single().Value);
    }

    [TestMethod]
    public void Build_ArraySubquery_ProducesArrayExpression()
    {
        var typeNames = SelectQuery.From<CardType>("ct")
            .Select(Expr.Col<Type>("t", x => x.Name))
            .Join<Type>(JoinKind.Inner, "t", Condition.Equal(
                Expr.Col<Type>("t", x => x.Id),
                Expr.Col<CardType>("ct", x => x.TypeId)))
            .Where(Condition.Equal(Expr.Col<CardType>("ct", x => x.CardId), Expr.Col<Card>("c", x => x.Id)))
            .OrderBy(Expr.Col<Type>("t", x => x.Name));

        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Select(Expr.ArraySubquery(typeNames), "Types")
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id', ARRAY(SELECT 't'.'Name' FROM 'CardTypes' 'ct' " +
                "INNER JOIN 'Types' 't' ON 't'.'Id' = 'ct'.'TypeId' " +
                "WHERE 'ct'.'CardId' = 'c'.'Id' ORDER BY 't'.'Name' ASC) AS 'Types' FROM 'Cards' 'c'"),
            built.Sql);
    }

    [TestMethod]
    public void Build_ScalarSubqueryWithLimit_ParameterizesLimit()
    {
        var firstExpansion = SelectQuery.From<CardExpansion>("ce")
            .Select(Expr.Col<Expansion>("e", x => x.Name))
            .Join<Expansion>(JoinKind.Inner, "e", Condition.Equal(
                Expr.Col<Expansion>("e", x => x.Id),
                Expr.Col<CardExpansion>("ce", x => x.ExpansionId)))
            .Where(Condition.Equal(Expr.Col<CardExpansion>("ce", x => x.CardId), Expr.Col<Card>("c", x => x.Id)))
            .OrderBy(Expr.Col<Expansion>("e", x => x.Id))
            .Limit(1);

        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Select(Expr.ScalarSubquery(firstExpansion), "Set")
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id', (SELECT 'e'.'Name' FROM 'CardExpansions' 'ce' " +
                "INNER JOIN 'Expansions' 'e' ON 'e'.'Id' = 'ce'.'ExpansionId' " +
                "WHERE 'ce'.'CardId' = 'c'.'Id' ORDER BY 'e'.'Id' ASC LIMIT @p0) AS 'Set' FROM 'Cards' 'c'"),
            built.Sql);
        Assert.AreEqual(1, built.Parameters.Single().Value);
    }

    [TestMethod]
    public void Build_UnionAllWithKeyAndCastToText_UnifiesColumnTypes()
    {
        var aspects = SelectQuery.From<Aspect>("a")
            .Distinct()
            .Select(Expr.Param("aspect"), "Key")
            .Select(Expr.CastText(Expr.Col<Aspect>("a", x => x.Name)), "Value");
        var costs = SelectQuery.From<Card>("c")
            .Distinct()
            .Select(Expr.Param("cost"), "Key")
            .Select(Expr.CastText(Expr.Col<Card>("c", x => x.Cost)), "Value")
            .Where(Condition.IsNotNull(Expr.Col<Card>("c", x => x.Cost)));

        var built = UnionAllQuery.Of(aspects, costs).Build();

        Assert.AreEqual(
            Sql("(SELECT DISTINCT @p0 AS 'Key', CAST('a'.'Name' AS text) AS 'Value' FROM 'Aspects' 'a') " +
                "UNION ALL " +
                "(SELECT DISTINCT @p1 AS 'Key', CAST('c'.'Cost' AS text) AS 'Value' FROM 'Cards' 'c' " +
                "WHERE 'c'.'Cost' IS NOT NULL)"),
            built.Sql);
        Assert.AreEqual("aspect", built.Parameters[0].Value);
        Assert.AreEqual("cost", built.Parameters[1].Value);
    }

    [TestMethod]
    public void Build_SelectColumns_ListsOnlyMappedColumns()
    {
        var sql = SelectQuery.From<Card>("c").SelectColumns<Card>("c").Build().Sql;

        StringAssert.Contains(sql, Sql("'c'.'Id'"));
        StringAssert.Contains(sql, Sql("'c'.'CardNumber'"));
        StringAssert.Contains(sql, Sql("'c'.'Unique'"));
        StringAssert.Contains(sql, Sql("'c'.'PublishedAt'"));
        Assert.IsFalse(sql.Contains(Sql("'c'.'TypeId'")), "[NotMapped] свойство не должно попасть в SELECT.");
        Assert.IsFalse(sql.Contains(Sql("'c'.'CardTypes'")), "Навигационное свойство не должно попасть в SELECT.");
    }

    // ---------- Параметризация и защита от SQL-инъекций ----------

    [TestMethod]
    public void Build_SameParameterUsedTwice_GetsSingleName()
    {
        var token = Expr.Param("rebel");
        var zero = Expr.Param(0);
        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Where(Condition.Or(
                Condition.Compare(Expr.Strpos(Expr.Lower(Expr.Col<Card>("c", x => x.Title)), token),
                    CompareOperator.GreaterThan, zero),
                Condition.Compare(
                    Expr.Strpos(Expr.Lower(Expr.Coalesce(Expr.Col<Card>("c", x => x.Subtitle), Expr.Param(""))), token),
                    CompareOperator.GreaterThan,
                    zero)))
            .Build();

        Assert.AreEqual(
            Sql("SELECT 'c'.'Id' FROM 'Cards' 'c' WHERE (strpos(lower('c'.'Title'), @p0) > @p1 " +
                "OR strpos(lower(coalesce('c'.'Subtitle', @p2)), @p0) > @p1)"),
            built.Sql);
        Assert.AreEqual(3, built.Parameters.Count);
    }

    [TestMethod]
    public void Build_HostileValues_StayOutOfSqlText()
    {
        const string hostile = "'; DROP TABLE \"Cards\"; --";
        var built = SelectQuery.From<Card>("c")
            .Select(Expr.Col<Card>("c", x => x.Id))
            .Where(Condition.Or(
                Condition.Compare(
                    Expr.Strpos(Expr.Lower(Expr.Col<Card>("c", x => x.Title)), Expr.Param(hostile)),
                    CompareOperator.GreaterThan,
                    Expr.Param(0)),
                Condition.In(Expr.Col<Card>("c", x => x.Arena), new[] { hostile, "100%_\\" })))
            .Build();

        Assert.IsFalse(built.Sql.Contains("DROP"), "Значение пользователя попало в текст SQL.");
        Assert.IsFalse(built.Sql.Contains("--"), "Значение пользователя попало в текст SQL.");
        Assert.IsFalse(built.Sql.Contains('\''), "В тексте SQL не должно быть строковых литералов.");
        Assert.AreEqual(hostile, built.Parameters[0].Value);
        CollectionAssert.AreEqual(new[] { hostile, "100%_\\" }, (string[])built.Parameters[2].Value);
    }

    [TestMethod]
    public void Build_UnsafeAliasesAreRejected()
    {
        TestAssert.ThrowsException<ArgumentException>(() => SelectQuery.From<Card>("c; DROP TABLE Cards"));
        TestAssert.ThrowsException<ArgumentException>(() => SelectQuery.From<Card>("c\" OR 1=1 --"));
        TestAssert.ThrowsException<ArgumentException>(() => SelectQuery.From<Card>(""));
        TestAssert.ThrowsException<ArgumentException>(() => Expr.Col<Card>("c x", x => x.Id));
        TestAssert.ThrowsException<ArgumentException>(() =>
            SelectQuery.From<Card>("c").Select(Expr.Col<Card>("c", x => x.Id), "Bad Alias"));
        TestAssert.ThrowsException<ArgumentException>(() =>
            SelectQuery.From<Card>("c").Join<Aspect>(JoinKind.Inner, "a;--", Condition.True));
        TestAssert.ThrowsException<ArgumentException>(() => SelectQuery.From<Card>("c").SelectColumns<Card>("c'"));
    }

    [TestMethod]
    public void Build_UnregisteredAndUnmappedColumnsAreRejected()
    {
        TestAssert.ThrowsException<ArgumentException>(() => SelectQuery.From<UnregisteredEntity>("u"));
        TestAssert.ThrowsException<ArgumentException>(() => Expr.Col<UnregisteredEntity>("u", x => x.Id));
        TestAssert.ThrowsException<ArgumentException>(() => Expr.Col<Aspect>("a", x => x.CardAspects));
        TestAssert.ThrowsException<ArgumentException>(() => Expr.Col<Card>("c", x => x.TypeId));
        TestAssert.ThrowsException<ArgumentException>(() => Expr.Col<Card>("c", x => x.Id + 1));
        Assert.IsTrue(OrmSchema.IsRegistered(typeof(Card)));
        Assert.IsFalse(OrmSchema.IsRegistered(typeof(UnregisteredEntity)));
    }

    // ---------- Некорректные и пустые условия ----------

    [TestMethod]
    public void Build_IncompleteQuery_ThrowsInvalidOperation()
    {
        TestAssert.ThrowsException<InvalidOperationException>(() => SelectQuery.From<Card>("c").Build());
    }

    [TestMethod]
    public void Conditions_InvalidArguments_Throw()
    {
        var column = Expr.Col<Card>("c", x => x.Id);

        TestAssert.ThrowsException<ArgumentNullException>(() => Expr.Param(null!));
        TestAssert.ThrowsException<NotSupportedException>(() => Expr.Param(new object()));
        TestAssert.ThrowsException<ArgumentNullException>(() => Condition.In(column, (IEnumerable<string>)null!));
        TestAssert.ThrowsException<ArgumentException>(() => Condition.In(column, new string[] { null! }));
        TestAssert.ThrowsException<ArgumentException>(() => Condition.And(new Condition[] { null! }));
        TestAssert.ThrowsException<ArgumentNullException>(() => Condition.Not(null!));
        TestAssert.ThrowsException<ArgumentNullException>(() => Condition.Exists(null!));
        TestAssert.ThrowsException<ArgumentNullException>(() => SelectQuery.From<Card>("c").Where(null!));
        TestAssert.ThrowsException<ArgumentOutOfRangeException>(() => SelectQuery.From<Card>("c").Limit(-1));
        TestAssert.ThrowsException<ArgumentOutOfRangeException>(() => SelectQuery.From<Card>("c").Offset(-1));
        TestAssert.ThrowsException<ArgumentException>(() =>
            UnionAllQuery.Of(SelectQuery.From<Card>("c").Select(Expr.Col<Card>("c", x => x.Id))));
    }

    // ---------- OrmContext.QueryAsync: ошибки до подключения ----------

    [TestMethod]
    public async Task QueryAsync_WithNullQuery_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(UnreachableConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentNullException>(() => context.QueryAsync<Card>(null!));
    }

    [TestMethod]
    public async Task QueryAsync_WithIncompleteQuery_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(UnreachableConnectionString);

        await TestAssert.ThrowsExceptionAsync<InvalidOperationException>(() =>
            context.QueryAsync<Card>(SelectQuery.From<Card>("c")));
    }

    [TestMethod]
    public async Task QueryAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(UnreachableConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();
        var query = SelectQuery.From<Card>("c").Select(Expr.Col<Card>("c", x => x.Id));

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.QueryAsync<Card>(query, cancellation.Token));
    }

    private sealed class UnregisteredEntity
    {
        public int Id { get; set; }
    }
}