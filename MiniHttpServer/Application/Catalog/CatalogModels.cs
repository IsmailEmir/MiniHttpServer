namespace ORM;

/// <summary>Категория каталога</summary>
public enum CatalogCategory
{
    Leaders,
    Bases,
    Others
}

/// <summary>Порядок сортировки каталога.</summary>
public enum CatalogSort
{
    NumberAsc,
    NumberDesc,
    NameAsc,
    NameDesc
}

/// <summary>Ключи фильтров каталога.</summary>
public static class CatalogFilterKeys
{
    public const string Aspect = "aspect";
    public const string Type = "type";
    public const string Cost = "cost";
    public const string Set = "set";
    public const string Hp = "hp";
    public const string Power = "power";
    public const string UpgradeHp = "upgradeHp";
    public const string UpgradePower = "upgradePower";
    public const string Arena = "arena";
    public const string Trait = "trait";
    public const string Keyword = "keyword";
    public const string Rarity = "rarity";

    public static IReadOnlyList<string> All { get; } = new[]
    {
        Aspect, Type, Cost, Set, Hp, Power, UpgradeHp, UpgradePower, Arena, Trait, Keyword, Rarity
    };

    /// <summary>Фильтры с переключателем Or/And.</summary>
    public static bool SupportsMethod(string key)
    {
        return key is Aspect or Trait or Keyword;
    }

    /// <summary>Числовые фильтры (значения сравниваются как целые числа).</summary>
    public static bool IsNumeric(string key)
    {
        return key is Cost or Hp or Power or UpgradeHp or UpgradePower;
    }
}

/// <summary>
///     Необработанные параметры запроса каталога, как они пришли из HTTP.
///     Значения фильтров передаются отдельными элементами массива: запятая внутри значения не разделитель.
/// </summary>
public sealed class CatalogRequest
{
    public string? Search { get; init; }
    public string? Category { get; init; }
    public string? Sort { get; init; }
    public string? Page { get; init; }
    public string? PageSize { get; init; }

    /// <summary>Ключ фильтра - все переданные значения (повторяющиеся параметры).</summary>
    public IReadOnlyDictionary<string, string[]> FilterValues { get; init; } = new Dictionary<string, string[]>();

    /// <summary>Ключ фильтра - значение режима ("and"/"or").</summary>
    public IReadOnlyDictionary<string, string?> FilterMethods { get; init; } = new Dictionary<string, string?>();
}

/// <summary>Выбранный фильтр после нормализации.</summary>
public sealed class CatalogFilter
{
    public CatalogFilter(string key, IReadOnlyList<string> values, bool matchAll, bool hasUnmatchableValues)
    {
        Key = key;
        Values = values;
        MatchAll = matchAll;
        HasUnmatchableValues = hasUnmatchableValues;
    }

    public string Key { get; }

    /// <summary>Пригодные значения (для числовых фильтров - целые числа в каноническом виде).</summary>
    public IReadOnlyList<string> Values { get; }

    /// <summary>Режим AND (все значения должны присутствовать); иначе OR.</summary>
    public bool MatchAll { get; }

    /// <summary>
    ///     Были значения, которые ни у одной карточки встретиться не могут (слишком длинные, нечисловые и т. п.).
    ///     Для OR они не влияют на результат, для AND результат всегда пуст.
    /// </summary>
    public bool HasUnmatchableValues { get; }
}

/// <summary>Нормализованный запрос каталога: безопасные значения, готовые к построению SQL.</summary>
public sealed class CatalogQuery
{
    /// <summary>Слова поиска в нижнем регистре (все должны найтись как подстроки).</summary>
    public IReadOnlyList<string> SearchTokens { get; init; } = Array.Empty<string>();

    /// <summary>Категория; null - без ограничения (режим List).</summary>
    public CatalogCategory? Category { get; init; }

    public CatalogSort Sort { get; init; } = CatalogSort.NumberAsc;
    public int Page { get; init; } = 1;
    public int PageSize { get; init; } = 40;

    /// <summary>Только выбранные фильтры.</summary>
    public IReadOnlyList<CatalogFilter> Filters { get; init; } = Array.Empty<CatalogFilter>();
}

/// <summary>Результат агрегирующего запроса: все найденные и разбивка по категориям.</summary>
public sealed class CatalogCounts
{
    public long Total { get; set; }
    public long Leaders { get; set; }
    public long Bases { get; set; }
    public long Others { get; set; }
}

/// <summary>Строка результата запроса значений фильтров.</summary>
public sealed class CatalogFacetRow
{
    public string Key { get; set; } = string.Empty;
    public string Value { get; set; } = string.Empty;
}

/// <summary>Страница результатов каталога.</summary>
public sealed class CatalogSearchResult
{
    public IReadOnlyList<CardApiDto> Items { get; init; } = Array.Empty<CardApiDto>();

    /// <summary>Сколько карточек найдено в текущей области (в выбранной категории или во всех).</summary>
    public int Total { get; init; }

    public int Page { get; init; }
    public int PageSize { get; init; }
    public int TotalPages { get; init; }

    /// <summary>Счётчики по категориям среди найденных карточек (не зависят от выбранной вкладки).</summary>
    public CatalogCounts Counts { get; init; } = new();
}