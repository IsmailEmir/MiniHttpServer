namespace ORM;

/// <summary>Оператор сравнения.</summary>
public enum CompareOperator
{
    Equal,
    NotEqual,
    LessThan,
    LessThanOrEqual,
    GreaterThan,
    GreaterThanOrEqual
}

/// <summary>Логическое условие SQL (для WHERE, ON, FILTER).</summary>
/// <remarks>
///     Создаётся только через статические методы; наследоваться за пределами сборки нельзя.
///     Пустое <see cref="And" /> даёт TRUE, пустое <see cref="Or" /> и пустое
///     <see cref="In(SqlExpr, IEnumerable{string})" /> - FALSE.
/// </remarks>
public abstract class Condition
{
    /// <summary>Всегда истинное условие (TRUE).</summary>
    public static Condition True { get; } = new ConstantCondition(true);

    /// <summary>Всегда ложное условие (FALSE).</summary>
    public static Condition False { get; } = new ConstantCondition(false);

    internal abstract void Write(SqlWriter writer);

    public static Condition Compare(SqlExpr left, CompareOperator op, SqlExpr right)
    {
        ArgumentNullException.ThrowIfNull(left);
        ArgumentNullException.ThrowIfNull(right);
        if (!Enum.IsDefined(op))
            throw new ArgumentOutOfRangeException(nameof(op));
        return new CompareCondition(left, op, right);
    }

    public static Condition Equal(SqlExpr left, SqlExpr right)
    {
        return Compare(left, CompareOperator.Equal, right);
    }

    /// <summary>left = ANY(@массив). Пустой набор значений даёт FALSE.</summary>
    public static Condition In(SqlExpr left, IEnumerable<string> values)
    {
        ArgumentNullException.ThrowIfNull(left);
        ArgumentNullException.ThrowIfNull(values);
        var array = values.ToArray();
        if (array.Any(v => v is null))
            throw new ArgumentException("Набор значений содержит null.", nameof(values));
        return array.Length == 0 ? False : new AnyCondition(left, new ParamExpr(array));
    }

    /// <summary>left = ANY(@массив). Пустой набор значений даёт FALSE.</summary>
    public static Condition In(SqlExpr left, IEnumerable<int> values)
    {
        ArgumentNullException.ThrowIfNull(left);
        ArgumentNullException.ThrowIfNull(values);
        var array = values.ToArray();
        return array.Length == 0 ? False : new AnyCondition(left, new ParamExpr(array));
    }

    public static Condition IsNull(SqlExpr value)
    {
        ArgumentNullException.ThrowIfNull(value);
        return new NullCondition(value, true);
    }

    public static Condition IsNotNull(SqlExpr value)
    {
        ArgumentNullException.ThrowIfNull(value);
        return new NullCondition(value, false);
    }

    /// <summary>EXISTS (подзапрос).</summary>
    public static Condition Exists(SelectQuery query)
    {
        ArgumentNullException.ThrowIfNull(query);
        return new ExistsCondition(query);
    }

    public static Condition And(params Condition[] conditions)
    {
        return new GroupCondition(conditions, " AND ", "TRUE");
    }

    public static Condition Or(params Condition[] conditions)
    {
        return new GroupCondition(conditions, " OR ", "FALSE");
    }

    public static Condition Not(Condition condition)
    {
        ArgumentNullException.ThrowIfNull(condition);
        return new NotCondition(condition);
    }
}

internal sealed class ConstantCondition : Condition
{
    private readonly bool _value;

    public ConstantCondition(bool value)
    {
        _value = value;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append(_value ? "TRUE" : "FALSE");
    }
}

internal sealed class CompareCondition : Condition
{
    private readonly SqlExpr _left;
    private readonly CompareOperator _operator;
    private readonly SqlExpr _right;

    public CompareCondition(SqlExpr left, CompareOperator op, SqlExpr right)
    {
        _left = left;
        _operator = op;
        _right = right;
    }

    internal override void Write(SqlWriter writer)
    {
        var symbol = _operator switch
        {
            CompareOperator.Equal => " = ",
            CompareOperator.NotEqual => " <> ",
            CompareOperator.LessThan => " < ",
            CompareOperator.LessThanOrEqual => " <= ",
            CompareOperator.GreaterThan => " > ",
            CompareOperator.GreaterThanOrEqual => " >= ",
            _ => throw new InvalidOperationException("Неизвестный оператор сравнения.")
        };

        _left.Write(writer);
        writer.Append(symbol);
        _right.Write(writer);
    }
}

internal sealed class AnyCondition : Condition
{
    private readonly SqlExpr _left;
    private readonly ParamExpr _values;

    public AnyCondition(SqlExpr left, ParamExpr values)
    {
        _left = left;
        _values = values;
    }

    internal override void Write(SqlWriter writer)
    {
        _left.Write(writer);
        writer.Append(" = ANY(");
        _values.Write(writer);
        writer.Append(")");
    }
}

internal sealed class NullCondition : Condition
{
    private readonly bool _isNull;
    private readonly SqlExpr _value;

    public NullCondition(SqlExpr value, bool isNull)
    {
        _value = value;
        _isNull = isNull;
    }

    internal override void Write(SqlWriter writer)
    {
        _value.Write(writer);
        writer.Append(_isNull ? " IS NULL" : " IS NOT NULL");
    }
}

internal sealed class ExistsCondition : Condition
{
    private readonly SelectQuery _query;

    public ExistsCondition(SelectQuery query)
    {
        _query = query;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append("EXISTS (");
        _query.WriteTo(writer);
        writer.Append(")");
    }
}

internal sealed class NotCondition : Condition
{
    private readonly Condition _inner;

    public NotCondition(Condition inner)
    {
        _inner = inner;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append("NOT (");
        _inner.Write(writer);
        writer.Append(")");
    }
}

internal sealed class GroupCondition : Condition
{
    private readonly string _emptyText;
    private readonly Condition[] _items;
    private readonly string _separator;

    public GroupCondition(Condition[] items, string separator, string emptyText)
    {
        ArgumentNullException.ThrowIfNull(items);
        if (items.Any(c => c is null))
            throw new ArgumentException("Группа условий содержит null.", nameof(items));
        _items = items;
        _separator = separator;
        _emptyText = emptyText;
    }

    internal override void Write(SqlWriter writer)
    {
        if (_items.Length == 0)
        {
            writer.Append(_emptyText);
            return;
        }

        if (_items.Length == 1)
        {
            _items[0].Write(writer);
            return;
        }

        writer.Append("(");
        for (var i = 0; i < _items.Length; i++)
        {
            if (i > 0)
                writer.Append(_separator);
            _items[i].Write(writer);
        }

        writer.Append(")");
    }
}