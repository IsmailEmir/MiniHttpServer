using System.Globalization;

namespace ORM;

/// <summary>
///     Превращает необработанные параметры (CatalogRequest) в безопасный CatalogQuery.
///     Некорректные значения не приводят к ошибке: заменяются значениями по умолчанию.
/// </summary>
public static class CatalogQueryNormalizer
{
    public const int MaxSearchLength = 100;
    public const int MaxSearchTokens = 10;
    public const int MaxFilterValues = 50;
    public const int MaxValueLength = 200;
    public const int DefaultPageSize = 40;

    private static readonly int[] AllowedPageSizes = { 20, 40, 60 };

    public static CatalogQuery Normalize(CatalogRequest request)
    {
        ArgumentNullException.ThrowIfNull(request);

        return new CatalogQuery
        {
            SearchTokens = Tokenize(request.Search),
            Category = ParseCategory(request.Category),
            Sort = ParseSort(request.Sort),
            Page = ParsePage(request.Page),
            PageSize = ParsePageSize(request.PageSize),
            Filters = BuildFilters(request)
        };
    }

    private static IReadOnlyList<string> Tokenize(string? search)
    {
        if (string.IsNullOrWhiteSpace(search))
            return Array.Empty<string>();

        var text = search.Length > MaxSearchLength ? search[..MaxSearchLength] : search;
        if (text.Length > 0 && char.IsHighSurrogate(text[^1]))
            text = text[..^1];

        return text
            .Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries)
            .Select(token => token.ToLowerInvariant())
            .Take(MaxSearchTokens)
            .ToArray();
    }

    private static CatalogCategory? ParseCategory(string? value)
    {
        return value?.Trim().ToLowerInvariant() switch
        {
            "leaders" => CatalogCategory.Leaders,
            "bases" => CatalogCategory.Bases,
            "others" => CatalogCategory.Others,
            _ => null
        };
    }

    private static CatalogSort ParseSort(string? value)
    {
        return value?.Trim().ToLowerInvariant() switch
        {
            "number-desc" => CatalogSort.NumberDesc,
            "name-asc" => CatalogSort.NameAsc,
            "name-desc" => CatalogSort.NameDesc,
            _ => CatalogSort.NumberAsc
        };
    }

    private static int ParsePage(string? value)
    {
        return int.TryParse(value, NumberStyles.None, CultureInfo.InvariantCulture, out var page) && page >= 1
            ? page
            : 1;
    }

    private static int ParsePageSize(string? value)
    {
        return int.TryParse(value, NumberStyles.None, CultureInfo.InvariantCulture, out var size)
               && AllowedPageSizes.Contains(size)
            ? size
            : DefaultPageSize;
    }

    private static IReadOnlyList<CatalogFilter> BuildFilters(CatalogRequest request)
    {
        var filters = new List<CatalogFilter>();

        foreach (var key in CatalogFilterKeys.All)
        {
            if (!request.FilterValues.TryGetValue(key, out var raw) || raw is null)
                continue;

            var selected = raw
                .Where(value => !string.IsNullOrEmpty(value))
                .Distinct(StringComparer.Ordinal)
                .ToList();
            if (selected.Count == 0)
                continue;

            var numeric = CatalogFilterKeys.IsNumeric(key);
            var usable = new List<string>();
            var hasUnmatchable = false;
            foreach (var value in selected)
            {
                if (usable.Count >= MaxFilterValues || !IsUsable(value, numeric))
                {
                    hasUnmatchable = true;
                    continue;
                }

                usable.Add(value);
            }

            var matchAll = CatalogFilterKeys.SupportsMethod(key)
                           && request.FilterMethods.TryGetValue(key, out var method)
                           && string.Equals(method?.Trim(), "and", StringComparison.OrdinalIgnoreCase);

            filters.Add(new CatalogFilter(key, usable, matchAll, hasUnmatchable));
        }

        return filters;
    }

    private static bool IsUsable(string value, bool numeric)
    {
        if (value.Length > MaxValueLength)
            return false;
        if (!numeric)
            return true;

        return int.TryParse(value, NumberStyles.AllowLeadingSign, CultureInfo.InvariantCulture, out var number)
               && number.ToString(CultureInfo.InvariantCulture) == value;
    }
}