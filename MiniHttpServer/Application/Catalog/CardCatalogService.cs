namespace ORM;

/// <summary>
///     Сервис каталога карточек: проверяет и нормализует параметры, определяет нужную страницу
///     и обращается к репозиторию. Фильтрацию, сортировку, подсчёт и пагинацию выполняет PostgreSQL.
/// </summary>
public sealed class CardCatalogService
{
    private readonly ICardRepository _repository;

    public CardCatalogService(ICardRepository repository)
    {
        _repository = repository ?? throw new ArgumentNullException(nameof(repository));
    }

    /// <summary>
    ///     Поиск по каталогу: не более двух запросов к БД (счётчики и страница; страница пропускается,
    ///     если ничего не найдено).
    /// </summary>
    public async Task<CatalogSearchResult> SearchAsync(CatalogRequest request,
        CancellationToken cancellationToken = default)
    {
        Console.WriteLine("[Service] начал обработку запроса");

        var query = CatalogQueryNormalizer.Normalize(request);
        Console.WriteLine("[Service] Нормализовал поисковый запрос");


        Console.WriteLine("[Service] запрос количества совпадений в БД");
        var counts = await _repository.CountCatalogAsync(query, cancellationToken);

        var scopedTotal = query.Category switch
        {
            CatalogCategory.Leaders => counts.Leaders,
            CatalogCategory.Bases => counts.Bases,
            CatalogCategory.Others => counts.Others,
            _ => counts.Total
        };

        var total = (int)Math.Min(Math.Max(scopedTotal, 0), int.MaxValue);
        var totalPages = Math.Max(1, (int)Math.Ceiling(total / (double)query.PageSize));

        // Страница за пределами диапазона приводится к последней
        var page = Math.Min(Math.Max(query.Page, 1), totalPages);

        IReadOnlyList<CardApiDto> items;
        if (total == 0)
        {
            Console.WriteLine("[Service] нет совпадений");
            items = Array.Empty<CardApiDto>();
        }
        else
        {
            Console.WriteLine("[Service] запрашиваю найденные карточки");
            items = await _repository.GetCatalogPageAsync(query, page, cancellationToken);
            Console.WriteLine($"[Service] нашел {items.Count} карточек");
        }

        Console.WriteLine("[Service] поиск завершен");
        return new CatalogSearchResult
        {
            Items = items,
            Total = total,
            Page = page,
            PageSize = query.PageSize,
            TotalPages = totalPages,
            Counts = counts
        };
    }

    /// <summary>Значения фильтров одним запросом к БД.</summary>
    public Task<IReadOnlyDictionary<string, string[]>> GetFacetsAsync(CancellationToken cancellationToken = default)
    {
        return _repository.GetCatalogFacetsAsync(cancellationToken);
    }
}