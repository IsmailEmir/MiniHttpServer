namespace ORM;

public interface ICardRepository
{
    Task<List<Card>> GetAllAsync();
    Task<Card?> GetByIdAsync(int id);
    Task<CardApiDto?> GetCardWithDetailsByIdAsync(int id);
    Task<List<CardApiDto>> GetCardsWithDetailsAsync();
    Task<int> InsertAsync(Card card);
    Task<int> UpdateAsync(Card card);
    Task<int> DeleteAsync(int id);

    //  Каталог: фильтрация, сортировка и пагинация выполняет PostgreSQL 

    /// <summary>Один агрегирующий запрос: всего найдено и разбивка по категориям.</summary>
    Task<CatalogCounts> CountCatalogAsync(CatalogQuery query, CancellationToken cancellationToken = default);

    /// <summary>Один запрос: только карточки указанной страницы (отфильтрованные и отсортированные в БД).</summary>
    Task<List<CardApiDto>> GetCatalogPageAsync(CatalogQuery query, int page,
        CancellationToken cancellationToken = default);

    /// <summary>Один запрос: значения фильтров, которые реально встречаются у карточек (ключ фильтра - значения).</summary>
    Task<IReadOnlyDictionary<string, string[]>> GetCatalogFacetsAsync(CancellationToken cancellationToken = default);
}