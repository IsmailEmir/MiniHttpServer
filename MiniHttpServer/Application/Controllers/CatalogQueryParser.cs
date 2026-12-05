using System.Collections.Specialized;
using System.Web;
using ORM;

namespace MiniHttpServer.Controllers;

/// <summary>
///     Разбирает query-строку каталога в CatalogRequest.
///     Значения повторяющихся параметров (?aspect=A&amp;aspect=B) извлекаются через GetValues как отдельные элементы:
///     Get() склеил бы их через запятую и испортил бы значения, содержащие запятую (например "Unit, Event &amp; Upgrade").
///     Ничего не проверяет по существу: проверка и нормализация выполняются в CatalogQueryNormalizer.
/// </summary>
public static class CatalogQueryParser
{
    public static CatalogRequest Parse(string? queryString)
    {
        var values = HttpUtility.ParseQueryString(queryString ?? string.Empty);

        var filterValues = new Dictionary<string, string[]>();
        var filterMethods = new Dictionary<string, string?>();

        foreach (var key in CatalogFilterKeys.All)
        {
            var list = GetAll(values, key);
            if (list.Length > 0)
                filterValues[key] = list;

            if (CatalogFilterKeys.SupportsMethod(key))
                filterMethods[key] = GetAll(values, key + "Method").FirstOrDefault();
        }

        return new CatalogRequest
        {
            Search = GetAll(values, "search").FirstOrDefault(),
            Category = GetAll(values, "category").FirstOrDefault(),
            Sort = GetAll(values, "sort").FirstOrDefault(),
            Page = GetAll(values, "page").FirstOrDefault(),
            PageSize = GetAll(values, "pageSize").FirstOrDefault(),
            FilterValues = filterValues,
            FilterMethods = filterMethods
        };
    }

    // Все значения параметра, имя параметра сравнивается без учёта регистра.
    private static string[] GetAll(NameValueCollection values, string name)
    {
        var result = new List<string>();
        foreach (var key in values.AllKeys)
        {
            if (key is null || !string.Equals(key, name, StringComparison.OrdinalIgnoreCase))
                continue;

            var list = values.GetValues(key);
            if (list is not null)
                result.AddRange(list);
        }

        return result.ToArray();
    }
}