using System.Collections.Concurrent;
using System.ComponentModel.DataAnnotations.Schema;
using System.Reflection;

namespace ORM;

/// <summary>
///     Определяет соответствие между сущностью и таблицей базы данных без необходимости
///     знать типы моделей приложения.
///     По умолчанию модель связывается с таблицей, имя которой образовано из имени класса
///     с добавлением буквы "s". Приложение может переопределить это соглашение
///     с помощью атрибута [Table] или метода Register<T>.
/// </summary>
public static class OrmSchema
{
    private static readonly ConcurrentDictionary<Type, string> RegisteredTables = new();

    /// <summary>
    ///     Регистрирует явное имя таблицы для сущности приложения.
    /// </summary>
    public static void Register<T>(string tableName)
    {
        Register(typeof(T), tableName);
    }

    /// <summary>
    ///     Регистрирует явное имя таблицы для сущности приложения.
    /// </summary>
    public static void Register(Type modelType, string tableName)
    {
        ArgumentNullException.ThrowIfNull(modelType);
        if (string.IsNullOrWhiteSpace(tableName))
            throw new ArgumentException("Table name cannot be empty.", nameof(tableName));
        if (!modelType.IsClass || modelType.IsAbstract)
            throw new ArgumentException("Mapped entity type must be a non-abstract class.", nameof(modelType));

        RegisteredTables[modelType] = tableName;
    }

    /// <summary>
    ///     Проверяет, может ли указанный тип рассматриваться как зарегистрированная сущность.
    /// </summary>
    public static bool IsRegistered(Type modelType)
    {
        return modelType is not null && modelType.IsClass && !modelType.IsAbstract &&
               (RegisteredTables.ContainsKey(modelType) ||
                !string.IsNullOrWhiteSpace(modelType.GetCustomAttribute<TableAttribute>()?.Name));
    }

    /// <summary>
    ///     Определяет имя таблицы на основе явной регистрации,
    ///     атрибута [Table] или имени по умолчанию с добавлением буквы "s".
    /// </summary>
    public static string GetTableName(Type modelType)
    {
        ArgumentNullException.ThrowIfNull(modelType);
        if (RegisteredTables.TryGetValue(modelType, out var registeredName))
            return registeredName;

        var attributeName = modelType.GetCustomAttribute<TableAttribute>()?.Name;
        if (!string.IsNullOrWhiteSpace(attributeName))
            return attributeName;

        throw new ArgumentException(
            $"Модель {modelType.Name} не зарегистрирована. Добавьте [Table] или вызовите OrmSchema.Register<T>().",
            nameof(modelType));
    }

    /// <summary>
    ///     Возвращает общедоступные скалярные свойства модели,
    ///     которые сопоставляются со столбцами таблицы.
    ///     Свойства с атрибутом [NotMapped] исключаются.
    /// </summary>
    internal static PropertyInfo[] GetMappedColumns(Type modelType)
    {
        return modelType
            .GetProperties(BindingFlags.Public | BindingFlags.Instance)
            .Where(p => p.CanRead && p.CanWrite && p.GetMethod?.IsPublic == true && p.SetMethod?.IsPublic == true)
            .Where(p => p.GetCustomAttribute<NotMappedAttribute>() is null && OrmContext.IsScalar(p.PropertyType))
            .ToArray();
    }
}