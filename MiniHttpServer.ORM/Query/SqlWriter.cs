using System.Globalization;
using System.Text;
using NpgsqlTypes;

namespace ORM;

/// <summary>Параметр сформированного запроса.</summary>
/// <param name="Name">Имя параметра вместе с '@', например "@p0".</param>
/// <param name="Value">Значение (никогда не попадает в текст SQL).</param>
/// <param name="DbType">Тип параметра PostgreSQL.</param>
public sealed record SqlParameterValue(string Name, object Value, NpgsqlDbType DbType);

/// <summary>Готовый SQL-текст и параметры.</summary>
public sealed record BuiltQuery(string Sql, IReadOnlyList<SqlParameterValue> Parameters);

/// <summary>
///     Накапливает текст SQL и параметры. Один и тот же объект-параметр,
///     использованный несколько раз, получает одно имя.
/// </summary>
internal sealed class SqlWriter
{
    private readonly Dictionary<ParamExpr, string> _names = new();
    private readonly List<SqlParameterValue> _parameters = new();
    private readonly StringBuilder _sql = new();

    public SqlWriter Append(string text)
    {
        _sql.Append(text);
        return this;
    }

    public void AppendParameter(ParamExpr parameter)
    {
        if (!_names.TryGetValue(parameter, out var name))
        {
            name = "@p" + _parameters.Count.ToString(CultureInfo.InvariantCulture);
            _names[parameter] = name;
            _parameters.Add(new SqlParameterValue(name, parameter.Value, SqlTypes.Infer(parameter.Value)));
        }

        _sql.Append(name);
    }

    public BuiltQuery Build()
    {
        return new BuiltQuery(_sql.ToString(), _parameters.ToArray());
    }
}

internal static class SqlTypes
{
    /// <summary>Определяет тип параметра PostgreSQL по типу значения.</summary>
    public static NpgsqlDbType Infer(object value)
    {
        return value switch
        {
            string => NpgsqlDbType.Text,
            int => NpgsqlDbType.Integer,
            long => NpgsqlDbType.Bigint,
            short => NpgsqlDbType.Smallint,
            bool => NpgsqlDbType.Boolean,
            decimal => NpgsqlDbType.Numeric,
            double => NpgsqlDbType.Double,
            DateTime => NpgsqlDbType.Timestamp,
            string[] => NpgsqlDbType.Array | NpgsqlDbType.Text,
            int[] => NpgsqlDbType.Array | NpgsqlDbType.Integer,
            long[] => NpgsqlDbType.Array | NpgsqlDbType.Bigint,
            _ => throw new NotSupportedException($"Тип параметра {value.GetType().Name} не поддерживается.")
        };
    }
}