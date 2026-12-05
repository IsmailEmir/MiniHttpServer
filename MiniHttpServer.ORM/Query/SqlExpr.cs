using System.Linq.Expressions;
using System.Reflection;

namespace ORM;

/// <summary>Выражение SQL (столбец, параметр, функция, подзапрос, счётчик).</summary>
/// <remarks>Создаётся только через <see cref="Expr" />; наследоваться за пределами сборки нельзя.</remarks>
public abstract class SqlExpr
{
    internal abstract void Write(SqlWriter writer);
}

/// <summary>Ссылка на столбец: "alias"."Column".</summary>
public sealed class ColumnExpr : SqlExpr
{
    private readonly string _alias;
    private readonly string _column;

    internal ColumnExpr(string alias, string column)
    {
        _alias = alias;
        _column = column;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append(OrmContext.QuoteIdentifier(_alias)).Append(".").Append(OrmContext.QuoteIdentifier(_column));
    }
}

/// <summary>Значение, передаваемое параметром PostgreSQL.</summary>
public sealed class ParamExpr : SqlExpr
{
    internal ParamExpr(object value)
    {
        Value = value;
    }

    internal object Value { get; }

    internal override void Write(SqlWriter writer)
    {
        writer.AppendParameter(this);
    }
}

internal enum SqlFunction
{
    Lower,
    Strpos,
    RegexpReplace,
    Coalesce,
    CastText
}

/// <summary>Вызов функции из закрытого списка (lower, strpos, regexp_replace, coalesce, CAST AS text).</summary>
public sealed class FuncExpr : SqlExpr
{
    private readonly SqlExpr[] _arguments;
    private readonly SqlFunction _function;

    internal FuncExpr(SqlFunction function, params SqlExpr[] arguments)
    {
        foreach (var argument in arguments)
            ArgumentNullException.ThrowIfNull(argument);
        _function = function;
        _arguments = arguments;
    }

    internal override void Write(SqlWriter writer)
    {
        if (_function == SqlFunction.CastText)
        {
            writer.Append("CAST(");
            _arguments[0].Write(writer);
            writer.Append(" AS text)");
            return;
        }

        var name = _function switch
        {
            SqlFunction.Lower => "lower",
            SqlFunction.Strpos => "strpos",
            SqlFunction.RegexpReplace => "regexp_replace",
            SqlFunction.Coalesce => "coalesce",
            _ => throw new InvalidOperationException("Неизвестная SQL-функция.")
        };

        writer.Append(name).Append("(");
        for (var i = 0; i < _arguments.Length; i++)
        {
            if (i > 0)
                writer.Append(", ");
            _arguments[i].Write(writer);
        }

        writer.Append(")");
    }
}

/// <summary>COUNT(*) или COUNT(*) FILTER (WHERE условие).</summary>
public sealed class CountExpr : SqlExpr
{
    private readonly Condition? _filter;

    internal CountExpr(Condition? filter)
    {
        _filter = filter;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append("COUNT(*)");
        if (_filter is null)
            return;

        writer.Append(" FILTER (WHERE ");
        _filter.Write(writer);
        writer.Append(")");
    }
}

/// <summary>Скалярный подзапрос (...) или ARRAY(...).</summary>
public sealed class SubqueryExpr : SqlExpr
{
    private readonly bool _asArray;
    private readonly SelectQuery _query;

    internal SubqueryExpr(SelectQuery query, bool asArray)
    {
        _query = query;
        _asArray = asArray;
    }

    internal override void Write(SqlWriter writer)
    {
        writer.Append(_asArray ? "ARRAY(" : "(");
        _query.WriteTo(writer);
        writer.Append(")");
    }
}

/// <summary>Фабрика выражений. Единственный способ получить столбец, параметр или функцию.</summary>
public static class Expr
{
    /// <summary>
    ///     Столбец зарегистрированной модели: <c>Expr.Col&lt;TEntity&gt;("e", x =&gt; x.Name)</c>.
    ///     Имя столбца берётся из свойства модели, а не из строки.
    /// </summary>
    /// <exception cref="ArgumentException">
    ///     Недопустимый алиас, модель не зарегистрирована или свойство не отображается на столбец.
    /// </exception>
    public static ColumnExpr Col<T>(string alias, Expression<Func<T, object?>> property) where T : class
    {
        OrmContext.QuoteIdentifier(alias);
        ArgumentNullException.ThrowIfNull(property);
        OrmSchema.GetTableName(typeof(T));

        var member = ExtractProperty(property);
        if (!OrmSchema.GetMappedColumns(typeof(T)).Any(p => p.Name == member.Name))
            throw new ArgumentException(
                $"Свойство {typeof(T).Name}.{member.Name} не отображается на столбец таблицы.", nameof(property));

        return new ColumnExpr(alias, OrmContext.GetColumnName(member));
    }

    /// <summary>Значение, передаваемое как параметр. Значение никогда не вставляется в текст SQL.</summary>
    /// <exception cref="NotSupportedException">Тип значения не поддерживается.</exception>
    public static ParamExpr Param(object value)
    {
        ArgumentNullException.ThrowIfNull(value);
        SqlTypes.Infer(value);
        return new ParamExpr(value);
    }

    public static SqlExpr Lower(SqlExpr value)
    {
        return new FuncExpr(SqlFunction.Lower, value);
    }

    public static SqlExpr Strpos(SqlExpr haystack, SqlExpr needle)
    {
        return new FuncExpr(SqlFunction.Strpos, haystack, needle);
    }

    public static SqlExpr RegexpReplace(SqlExpr source, SqlExpr pattern, SqlExpr replacement, SqlExpr flags)
    {
        return new FuncExpr(SqlFunction.RegexpReplace, source, pattern, replacement, flags);
    }

    public static SqlExpr Coalesce(SqlExpr first, SqlExpr second)
    {
        return new FuncExpr(SqlFunction.Coalesce, first, second);
    }

    public static SqlExpr CastText(SqlExpr value)
    {
        return new FuncExpr(SqlFunction.CastText, value);
    }

    /// <summary>COUNT(*); с условием - COUNT(*) FILTER (WHERE условие).</summary>
    public static SqlExpr CountAll(Condition? filter = null)
    {
        return new CountExpr(filter);
    }

    /// <summary>Подзапрос, возвращающий одно значение: (SELECT ...).</summary>
    public static SqlExpr ScalarSubquery(SelectQuery query)
    {
        ArgumentNullException.ThrowIfNull(query);
        return new SubqueryExpr(query, false);
    }

    /// <summary>Подзапрос, собираемый в массив: ARRAY(SELECT ...).</summary>
    public static SqlExpr ArraySubquery(SelectQuery query)
    {
        ArgumentNullException.ThrowIfNull(query);
        return new SubqueryExpr(query, true);
    }

    private static PropertyInfo ExtractProperty<T>(Expression<Func<T, object?>> property)
    {
        var body = property.Body;
        if (body is UnaryExpression { NodeType: ExpressionType.Convert or ExpressionType.ConvertChecked } unary)
            body = unary.Operand;

        if (body is MemberExpression { Member: PropertyInfo info, Expression: ParameterExpression })
            return info;

        throw new ArgumentException("Ожидается выражение вида x => x.Property.", nameof(property));
    }
}