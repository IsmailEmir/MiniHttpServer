namespace ORM;

/// <summary>Вид соединения таблиц.</summary>
public enum JoinKind
{
    Inner,
    Left
}

/// <summary>Направление сортировки.</summary>
public enum SortDirection
{
    Ascending,
    Descending
}

/// <summary>Параметризованный запрос, который можно выполнить через <see cref="IOrmContext.QueryAsync{T}" />.</summary>
public abstract class SqlQuery
{
    internal abstract void WriteTo(SqlWriter writer);

    /// <summary>Формирует SQL-текст и список параметров (без обращения к БД).</summary>
    /// <exception cref="InvalidOperationException">Запрос построен не полностью.</exception>
    public BuiltQuery Build()
    {
        var writer = new SqlWriter();
        WriteTo(writer);
        return writer.Build();
    }
}

/// <summary>
///     Построитель SELECT-запроса. Не потокобезопасен: каждый запрос создаётся заново.
///     Имена таблиц и столбцов берутся только из зарегистрированных моделей (<see cref="OrmSchema" />),
///     все значения передаются параметрами.
/// </summary>
public sealed class SelectQuery : SqlQuery
{
    private readonly List<SelectItem> _items = new();
    private readonly List<JoinClause> _joins = new();
    private readonly List<OrderClause> _order = new();
    private readonly List<Condition> _where = new();
    private string _alias = string.Empty;
    private bool _distinct;
    private int? _limit;
    private int? _offset;
    private string _table = string.Empty;

    private SelectQuery()
    {
    }

    /// <summary>Начинает запрос: FROM "Таблица" "alias".</summary>
    /// <exception cref="ArgumentException">Недопустимый алиас или незарегистрированная модель.</exception>
    public static SelectQuery From<T>(string alias) where T : class
    {
        OrmContext.QuoteIdentifier(alias);
        return new SelectQuery
        {
            _table = OrmSchema.GetTableName(typeof(T)),
            _alias = alias
        };
    }

    /// <summary>Добавляет выражение в список выбираемых столбцов.</summary>
    public SelectQuery Select(SqlExpr expression, string? alias = null)
    {
        ArgumentNullException.ThrowIfNull(expression);
        if (alias is not null)
            OrmContext.QuoteIdentifier(alias);
        _items.Add(new SelectItem(expression, alias));
        return this;
    }

    /// <summary>Добавляет все отображаемые столбцы модели: "alias"."Column", ...</summary>
    public SelectQuery SelectColumns<T>(string alias) where T : class
    {
        OrmContext.QuoteIdentifier(alias);
        OrmSchema.GetTableName(typeof(T));
        foreach (var property in OrmSchema.GetMappedColumns(typeof(T)))
            _items.Add(new SelectItem(new ColumnExpr(alias, OrmContext.GetColumnName(property)), null));
        return this;
    }

    /// <summary>Убирает повторяющиеся строки (SELECT DISTINCT).</summary>
    public SelectQuery Distinct()
    {
        _distinct = true;
        return this;
    }

    /// <summary>Добавляет JOIN зарегистрированной таблицы.</summary>
    public SelectQuery Join<T>(JoinKind kind, string alias, Condition on) where T : class
    {
        OrmContext.QuoteIdentifier(alias);
        ArgumentNullException.ThrowIfNull(on);
        if (!Enum.IsDefined(kind))
            throw new ArgumentOutOfRangeException(nameof(kind));
        _joins.Add(new JoinClause(kind, OrmSchema.GetTableName(typeof(T)), alias, on));
        return this;
    }

    /// <summary>Добавляет условие WHERE. Несколько вызовов объединяются через AND.</summary>
    public SelectQuery Where(Condition condition)
    {
        ArgumentNullException.ThrowIfNull(condition);
        _where.Add(condition);
        return this;
    }

    /// <summary>Добавляет выражение в ORDER BY.</summary>
    public SelectQuery OrderBy(SqlExpr expression, SortDirection direction = SortDirection.Ascending)
    {
        ArgumentNullException.ThrowIfNull(expression);
        if (!Enum.IsDefined(direction))
            throw new ArgumentOutOfRangeException(nameof(direction));
        _order.Add(new OrderClause(expression, direction));
        return this;
    }

    /// <summary>LIMIT (значение передаётся параметром).</summary>
    public SelectQuery Limit(int count)
    {
        ArgumentOutOfRangeException.ThrowIfNegative(count);
        _limit = count;
        return this;
    }

    /// <summary>OFFSET (значение передаётся параметром).</summary>
    public SelectQuery Offset(int count)
    {
        ArgumentOutOfRangeException.ThrowIfNegative(count);
        _offset = count;
        return this;
    }

    internal override void WriteTo(SqlWriter writer)
    {
        if (_table.Length == 0)
            throw new InvalidOperationException("Не указана таблица запроса.");
        if (_items.Count == 0)
            throw new InvalidOperationException("Не указан список выбираемых столбцов.");

        writer.Append(_distinct ? "SELECT DISTINCT " : "SELECT ");
        for (var i = 0; i < _items.Count; i++)
        {
            if (i > 0)
                writer.Append(", ");
            _items[i].Expression.Write(writer);
            if (_items[i].Alias is not null)
                writer.Append(" AS ").Append(OrmContext.QuoteIdentifier(_items[i].Alias!));
        }

        writer.Append(" FROM ")
            .Append(OrmContext.QuoteIdentifier(_table)).Append(" ")
            .Append(OrmContext.QuoteIdentifier(_alias));

        foreach (var join in _joins)
        {
            writer.Append(join.Kind == JoinKind.Left ? " LEFT JOIN " : " INNER JOIN ")
                .Append(OrmContext.QuoteIdentifier(join.Table)).Append(" ")
                .Append(OrmContext.QuoteIdentifier(join.Alias)).Append(" ON ");
            join.On.Write(writer);
        }

        if (_where.Count > 0)
        {
            writer.Append(" WHERE ");
            Condition.And(_where.ToArray()).Write(writer);
        }

        if (_order.Count > 0)
        {
            writer.Append(" ORDER BY ");
            for (var i = 0; i < _order.Count; i++)
            {
                if (i > 0)
                    writer.Append(", ");
                _order[i].Expression.Write(writer);
                writer.Append(_order[i].Direction == SortDirection.Descending ? " DESC" : " ASC");
            }
        }

        if (_limit is not null)
        {
            writer.Append(" LIMIT ");
            new ParamExpr(_limit.Value).Write(writer);
        }

        if (_offset is not null)
        {
            writer.Append(" OFFSET ");
            new ParamExpr(_offset.Value).Write(writer);
        }
    }

    private sealed record SelectItem(SqlExpr Expression, string? Alias);

    private sealed record JoinClause(JoinKind Kind, string Table, string Alias, Condition On);

    private sealed record OrderClause(SqlExpr Expression, SortDirection Direction);
}

/// <summary>
///     Объединение нескольких SELECT через UNION ALL. Сортировка и LIMIT для объединения не поддерживаются.
///     Столбцы всех частей должны иметь одинаковое число и совместимые типы (например, приведённые CAST к text).
/// </summary>
public sealed class UnionAllQuery : SqlQuery
{
    private readonly SelectQuery[] _parts;

    private UnionAllQuery(SelectQuery[] parts)
    {
        _parts = parts;
    }

    /// <exception cref="ArgumentException">Меньше двух запросов или есть null.</exception>
    public static UnionAllQuery Of(params SelectQuery[] parts)
    {
        ArgumentNullException.ThrowIfNull(parts);
        if (parts.Length < 2)
            throw new ArgumentException("Для UNION ALL нужно как минимум два запроса.", nameof(parts));
        if (parts.Any(p => p is null))
            throw new ArgumentException("Список запросов содержит null.", nameof(parts));
        return new UnionAllQuery(parts.ToArray());
    }

    internal override void WriteTo(SqlWriter writer)
    {
        for (var i = 0; i < _parts.Length; i++)
        {
            if (i > 0)
                writer.Append(" UNION ALL ");
            writer.Append("(");
            _parts[i].WriteTo(writer);
            writer.Append(")");
        }
    }
}