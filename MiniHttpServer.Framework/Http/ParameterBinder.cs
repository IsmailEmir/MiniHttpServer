using System.Globalization;
using System.Net;
using System.Reflection;
using System.Text;
using System.Web;

namespace MyFirstHttp.Framework.Http;

/// <summary>
///     Binds route, query-string and form values to controller action parameters.
///     A parameter named "body" receives the unmodified request body (for JSON APIs).
/// </summary>
public static class ParameterBinder
{
    public static async Task<object?[]> BindAsync(
        HttpListenerRequest request,
        ParameterInfo[] parameters,
        IReadOnlyDictionary<string, string>? routeValues = null)
    {
        var values = HttpUtility.ParseQueryString(request.Url?.Query ?? string.Empty);
        var rawBody = string.Empty;

        if (request.HasEntityBody)
        {
            using var reader = new StreamReader(
                request.InputStream,
                request.ContentEncoding ?? Encoding.UTF8,
                true,
                1024,
                true);
            rawBody = await reader.ReadToEndAsync();

            if (IsFormUrlEncoded(request.ContentType))
            {
                var formValues = HttpUtility.ParseQueryString(rawBody);
                foreach (var key in formValues.AllKeys)
                    if (!string.IsNullOrEmpty(key))
                        values.Set(key, formValues[key]);
            }
        }

        var args = new object?[parameters.Length];
        for (var i = 0; i < parameters.Length; i++)
        {
            var parameter = parameters[i];
            var name = parameter.Name ?? string.Empty;

            if (name.Equals("body", StringComparison.OrdinalIgnoreCase) && parameter.ParameterType == typeof(string))
            {
                args[i] = rawBody;
                continue;
            }

            var value = FindValue(routeValues, name)
                        ?? values.Get(name)
                        ?? values.Get(name.ToLowerInvariant());

            if (value is not null)
                args[i] = ConvertValue(value, parameter.ParameterType, name);
            else if (parameter.HasDefaultValue)
                args[i] = parameter.DefaultValue;
            else if (IsNullable(parameter.ParameterType))
                args[i] = null;
            else
                throw new ParameterBindingException($"Не задан обязательный параметр '{name}'.");
        }

        return args;
    }

    private static bool IsFormUrlEncoded(string? contentType)
    {
        return contentType?.StartsWith("application/x-www-form-urlencoded", StringComparison.OrdinalIgnoreCase) == true;
    }

    private static string? FindValue(IReadOnlyDictionary<string, string>? values, string name)
    {
        if (values is null) return null;
        foreach (var pair in values)
            if (pair.Key.Equals(name, StringComparison.OrdinalIgnoreCase))
                return pair.Value;
        return null;
    }

    private static object? ConvertValue(string value, Type targetType, string parameterName)
    {
        var actualType = Nullable.GetUnderlyingType(targetType) ?? targetType;
        try
        {
            if (actualType == typeof(string)) return value;
            if (actualType.IsEnum) return Enum.Parse(actualType, value, true);
            if (actualType == typeof(Guid)) return Guid.Parse(value);
            if (actualType == typeof(DateTime)) return DateTime.Parse(value, CultureInfo.InvariantCulture);
            if (actualType == typeof(DateTimeOffset)) return DateTimeOffset.Parse(value, CultureInfo.InvariantCulture);
            if (actualType == typeof(bool))
            {
                if (value == "1") return true;
                if (value == "0") return false;
                return bool.Parse(value);
            }

            return Convert.ChangeType(value, actualType, CultureInfo.InvariantCulture);
        }
        catch (Exception ex) when (ex is FormatException or InvalidCastException or OverflowException
                                       or ArgumentException)
        {
            throw new ParameterBindingException($"Параметр '{parameterName}' имеет недопустимое значение.", ex);
        }
    }

    private static bool IsNullable(Type type)
    {
        return !type.IsValueType || Nullable.GetUnderlyingType(type) is not null;
    }
}

public sealed class ParameterBindingException : Exception
{
    public ParameterBindingException(string message) : base(message)
    {
    }

    public ParameterBindingException(string message, Exception innerException) : base(message, innerException)
    {
    }
}