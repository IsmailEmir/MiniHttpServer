namespace Templater;

/// <summary>
///     Явно помеченная доверенная HTML-разметка. Использовать только для фрагментов,
///     сформированных приложением и прошедших необходимую контекстную проверку.
/// </summary>
public sealed class HtmlSafeString
{
    public HtmlSafeString(string value)
    {
        Value = value ?? throw new ArgumentNullException(nameof(value));
    }

    public string Value { get; }

    public override string ToString()
    {
        return Value;
    }
}