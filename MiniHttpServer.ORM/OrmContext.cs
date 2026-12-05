using System.ComponentModel.DataAnnotations.Schema;
using System.Globalization;
using System.Reflection;
using System.Text.RegularExpressions;
using Npgsql;
using NpgsqlTypes;

namespace ORM;

public sealed class OrmContext : IOrmContext
{
    private static readonly Regex IdentifierPattern = new(@"^[A-Za-z_][A-Za-z0-9_]*$", RegexOptions.Compiled);
    private readonly string _connectionString;

    public OrmContext(string connectionString)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(connectionString);
        _connectionString = connectionString;
    }

    public async Task<IReadOnlyList<T>> GetAllAsync<T>(string tableName, CancellationToken cancellationToken = default)
        where T : class, new()
    {
        var sql = $"SELECT * FROM {QuoteIdentifier(tableName)}";
        var result = new List<T>();

        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new NpgsqlCommand(sql, connection);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);

        while (await reader.ReadAsync(cancellationToken))
            result.Add(MapRow<T>(reader));

        return result;
    }

    public async Task<int> InsertAsync<T>(string tableName, T entity, CancellationToken cancellationToken = default)
        where T : class
    {
        var quotedTableName = QuoteIdentifier(tableName);
        ArgumentNullException.ThrowIfNull(entity);
        var properties = GetMappedProperties<T>()
            .Where(p => p.Name != "Id" && p.GetCustomAttribute<DatabaseGeneratedAttribute>() is null)
            .ToArray();
        if (properties.Length == 0)
            throw new InvalidOperationException($"У модели {typeof(T).Name} нет столбцов для INSERT.");

        var columns = string.Join(", ", properties.Select(p => QuoteIdentifier(GetColumnName(p))));
        var parameters = string.Join(", ", properties.Select((_, i) => $"@p{i}"));
        var sql = $"INSERT INTO {quotedTableName} ({columns}) VALUES ({parameters})";

        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new NpgsqlCommand(sql, connection);
        AddEntityParameters(command, properties, entity);
        return await command.ExecuteNonQueryAsync(cancellationToken);
    }

    public async Task<int> UpdateAsync<T>(string tableName, int id, T entity,
        CancellationToken cancellationToken = default)
        where T : class
    {
        var quotedTableName = QuoteIdentifier(tableName);
        ArgumentNullException.ThrowIfNull(entity);
        var properties = GetMappedProperties<T>()
            .Where(p => p.Name != "Id" && p.GetCustomAttribute<DatabaseGeneratedAttribute>() is null)
            .ToArray();
        if (properties.Length == 0)
            return 0;

        var assignments =
            string.Join(", ", properties.Select((p, i) => $"{QuoteIdentifier(GetColumnName(p))} = @p{i}"));
        var sql = $"UPDATE {quotedTableName} SET {assignments} WHERE {QuoteIdentifier("Id")} = @id";

        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new NpgsqlCommand(sql, connection);
        AddEntityParameters(command, properties, entity);
        command.Parameters.AddWithValue("@id", id);
        return await command.ExecuteNonQueryAsync(cancellationToken);
    }

    public async Task<int> DeleteAsync(string tableName, int id, CancellationToken cancellationToken = default)
    {
        var sql = $"DELETE FROM {QuoteIdentifier(tableName)} WHERE {QuoteIdentifier("Id")} = @id";
        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.AddWithValue("@id", id);
        return await command.ExecuteNonQueryAsync(cancellationToken);
    }

    public async Task<T?> GetByIdAsync<T>(string tableName, int id, CancellationToken cancellationToken = default)
        where T : class, new()
    {
        var sql = $"SELECT * FROM {QuoteIdentifier(tableName)} WHERE {QuoteIdentifier("Id")} = @id";
        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new NpgsqlCommand(sql, connection);
        command.Parameters.AddWithValue("@id", id);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);
        return await reader.ReadAsync(cancellationToken) ? MapRow<T>(reader) : null;
    }

    /// <inheritdoc />
    public async Task<IReadOnlyList<T>> QueryAsync<T>(SqlQuery query, CancellationToken cancellationToken = default)
        where T : class, new()
    {
        ArgumentNullException.ThrowIfNull(query);

        // SQL и параметры формируются до подключения: ошибки в запросе не доходят до БД.
        var built = query.Build();
        Console.WriteLine("[ORM] сформулировал sql запрос");
        Console.WriteLine($"{built.Sql}");

        Console.WriteLine("Параметры запроса:");
        foreach (var parameter in built.Parameters) Console.WriteLine($"{parameter.Name} = {parameter.Value}");

        var result = new List<T>();

        await using var connection = new NpgsqlConnection(_connectionString);

        Console.WriteLine("[ORM] подключаемся к постгре");
        await connection.OpenAsync(cancellationToken);
        Console.WriteLine("[ORM] подключение установлено");


        await using var command = new NpgsqlCommand(built.Sql, connection);
        foreach (var parameter in built.Parameters)
            command.Parameters.Add(new NpgsqlParameter(parameter.Name, parameter.DbType) { Value = parameter.Value });

        Console.WriteLine("[ORM] выполнение SQL-запроса");
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);
        Console.WriteLine("[ORM] запрос выполнен, читаю результаты");

        while (await reader.ReadAsync(cancellationToken))
        {
            var item = MapRow<T>(reader);
            result.Add(item);

            Console.WriteLine($"[ORM] получена и преобразована запись {result.Count}");
        }

        Console.WriteLine($"[ORM] всего получено записей {result.Count}");

        return result;
    }

    private static T MapRow<T>(NpgsqlDataReader reader) where T : class, new()
    {
        var entity = new T();
        var properties = GetReadableProperties<T>();
        var ordinals = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
        for (var i = 0; i < reader.FieldCount; i++)
            ordinals[reader.GetName(i)] = i;

        foreach (var property in properties)
        {
            if (!ordinals.TryGetValue(GetColumnName(property), out var ordinal) || reader.IsDBNull(ordinal))
                continue;

            var raw = reader.GetValue(ordinal);
            var targetType = Nullable.GetUnderlyingType(property.PropertyType) ?? property.PropertyType;
            var columnName = GetColumnName(property);

            if (raw is DateOnly dateOnly && targetType == typeof(DateTime))
                raw = dateOnly.ToDateTime(TimeOnly.MinValue);

            try
            {
                var converted = targetType.IsInstanceOfType(raw) ? raw
                    : targetType.IsEnum ? raw is string enumName
                        ? Enum.Parse(targetType, enumName, true)
                        : Enum.ToObject(targetType, raw)
                    : Convert.ChangeType(raw, targetType, CultureInfo.InvariantCulture);
                property.SetValue(entity, converted);
            }
            catch (InvalidCastException ex)
            {
                Console.WriteLine(
                    $"[ORMDIAG] Entity: {typeof(T).Name} | Property: {property.Name} | Column: {columnName} | PropertyType: {property.PropertyType.Name} | TargetType: {targetType.Name} | raw.GetType(): {raw.GetType().FullName} | raw.ToString(): {raw?.ToString() ?? "null"} | Ordinal: {ordinal}");
                throw new InvalidCastException(
                    $"Failed converting property '{property.Name}' (column '{columnName}') of type {property.PropertyType.Name} to {targetType.Name}. raw type: {raw?.GetType().FullName ?? "null"}",
                    ex);
            }
        }

        return entity;
    }

    private static PropertyInfo[] GetMappedProperties<T>()
    {
        return typeof(T)
            .GetProperties(BindingFlags.Public | BindingFlags.Instance)
            .Where(p => p.CanRead && p.CanWrite && p.GetMethod?.IsPublic == true && p.SetMethod?.IsPublic == true)
            .Where(p => p.GetCustomAttribute<NotMappedAttribute>() is null && IsScalar(p.PropertyType))
            .ToArray();
    }

    // Для чтения результатов запросов дополнительно поддерживаются массивы скаляров (text[], int[], ...).
    // Insert/Update продолжают использовать GetMappedProperties и массивы не записывают.
    private static PropertyInfo[] GetReadableProperties<T>()
    {
        return typeof(T)
            .GetProperties(BindingFlags.Public | BindingFlags.Instance)
            .Where(p => p.CanRead && p.CanWrite && p.GetMethod?.IsPublic == true && p.SetMethod?.IsPublic == true)
            .Where(p => p.GetCustomAttribute<NotMappedAttribute>() is null
                        && (IsScalar(p.PropertyType) ||
                            (p.PropertyType.IsArray && IsScalar(p.PropertyType.GetElementType()!))))
            .ToArray();
    }

    internal static bool IsScalar(Type type)
    {
        type = Nullable.GetUnderlyingType(type) ?? type;
        return type.IsEnum || type == typeof(string) || type == typeof(char)
               || type == typeof(byte) || type == typeof(sbyte) || type == typeof(short)
               || type == typeof(int) || type == typeof(long) || type == typeof(uint)
               || type == typeof(ulong) || type == typeof(bool) || type == typeof(decimal)
               || type == typeof(double) || type == typeof(float) || type == typeof(DateTime)
               || type == typeof(DateTimeOffset) || type == typeof(Guid) || type == typeof(TimeSpan)
               || type == typeof(DateOnly) || type == typeof(TimeOnly) || type == typeof(byte[]);
    }

    internal static string GetColumnName(PropertyInfo property)
    {
        return property.GetCustomAttribute<ColumnAttribute>()?.Name ?? property.Name;
    }

    private static void AddEntityParameters<T>(NpgsqlCommand command, PropertyInfo[] properties, T entity)
    {
        for (var i = 0; i < properties.Length; i++)
        {
            var property = properties[i];
            var value = property.GetValue(entity);
            var clrType = Nullable.GetUnderlyingType(property.PropertyType) ?? property.PropertyType;
            if (value is not null)
            {
                if (clrType.IsEnum) value = Convert.ToInt32(value, CultureInfo.InvariantCulture);
                else if (clrType == typeof(char)) value = value.ToString();
                else if (clrType == typeof(byte) || clrType == typeof(sbyte))
                    value = Convert.ToInt16(value, CultureInfo.InvariantCulture);
                else if (clrType == typeof(uint)) value = Convert.ToInt64(value, CultureInfo.InvariantCulture);
                else if (clrType == typeof(ulong)) value = Convert.ToDecimal(value, CultureInfo.InvariantCulture);
            }

            var parameter = new NpgsqlParameter($"@p{i}", GetNpgsqlDbType(property.PropertyType))
            {
                Value = value ?? DBNull.Value
            };
            command.Parameters.Add(parameter);
        }
    }

    private static NpgsqlDbType GetNpgsqlDbType(Type clrType)
    {
        clrType = Nullable.GetUnderlyingType(clrType) ?? clrType;
        if (clrType.IsEnum) return NpgsqlDbType.Integer;
        if (clrType == typeof(string)) return NpgsqlDbType.Text;
        if (clrType == typeof(int)) return NpgsqlDbType.Integer;
        if (clrType == typeof(long)) return NpgsqlDbType.Bigint;
        if (clrType == typeof(short) || clrType == typeof(byte) || clrType == typeof(sbyte))
            return NpgsqlDbType.Smallint;
        if (clrType == typeof(uint)) return NpgsqlDbType.Bigint;
        if (clrType == typeof(ulong)) return NpgsqlDbType.Numeric;
        if (clrType == typeof(char)) return NpgsqlDbType.Text;
        if (clrType == typeof(bool)) return NpgsqlDbType.Boolean;
        if (clrType == typeof(decimal)) return NpgsqlDbType.Numeric;
        if (clrType == typeof(double)) return NpgsqlDbType.Double;
        if (clrType == typeof(float)) return NpgsqlDbType.Real;
        if (clrType == typeof(DateTime)) return NpgsqlDbType.Timestamp;
        if (clrType == typeof(DateTimeOffset)) return NpgsqlDbType.TimestampTz;
        if (clrType == typeof(DateOnly)) return NpgsqlDbType.Date;
        if (clrType == typeof(TimeOnly) || clrType == typeof(TimeSpan)) return NpgsqlDbType.Time;
        if (clrType == typeof(Guid)) return NpgsqlDbType.Uuid;
        if (clrType == typeof(byte[])) return NpgsqlDbType.Bytea;
        throw new NotSupportedException($"Тип {clrType.Name} не поддерживается ORM.");
    }

    internal static string QuoteIdentifier(string identifier)
    {
        if (string.IsNullOrWhiteSpace(identifier) || !IdentifierPattern.IsMatch(identifier))
            throw new ArgumentException("Недопустимое имя SQL-идентификатора.", nameof(identifier));
        return $"\"{identifier}\"";
    }
}