using ORM;

/// <summary>Сервис каталога: нормализация, область итога, ограничение страницы, число обращений к репозиторию.</summary>
[TestClass]
public class CardCatalogServiceTests
{
    private static CatalogRequest Request(
        string? category = null,
        string? page = null,
        string? pageSize = null,
        string? search = null,
        Dictionary<string, string[]>? values = null)
    {
        return new CatalogRequest
        {
            Category = category,
            Page = page,
            PageSize = pageSize,
            Search = search,
            FilterValues = values ?? new Dictionary<string, string[]>()
        };
    }

    private static FakeRepository Repository(long total = 100, long leaders = 10, long bases = 5, long others = 85)
    {
        return new FakeRepository
        {
            Counts = new CatalogCounts { Total = total, Leaders = leaders, Bases = bases, Others = others }
        };
    }

    // ---------- Итог, страницы ----------

    [TestMethod]
    public async Task Search_TotalIsTakenFromSelectedCategory()
    {
        var repository = Repository();
        var service = new CardCatalogService(repository);

        var others = await service.SearchAsync(Request("others", pageSize: "20"));
        var leaders = await service.SearchAsync(Request("leaders", pageSize: "20"));
        var bases = await service.SearchAsync(Request("bases", pageSize: "20"));
        var all = await service.SearchAsync(Request(pageSize: "20"));

        Assert.AreEqual(85, others.Total);
        Assert.AreEqual(5, others.TotalPages);
        Assert.AreEqual(10, leaders.Total);
        Assert.AreEqual(1, leaders.TotalPages);
        Assert.AreEqual(5, bases.Total);
        Assert.AreEqual(100, all.Total, "Без категории (режим List) итог - все найденные карточки.");
        Assert.AreEqual(5, all.TotalPages);
    }

    [TestMethod]
    public async Task Search_CategoryCountsDoNotDependOnSelectedCategory()
    {
        var service = new CardCatalogService(Repository());

        var result = await service.SearchAsync(Request("bases"));

        Assert.AreEqual(10, result.Counts.Leaders);
        Assert.AreEqual(5, result.Counts.Bases);
        Assert.AreEqual(85, result.Counts.Others);
    }

    [TestMethod]
    public async Task Search_PageBeyondRangeIsClampedToLastPage()
    {
        var repository = Repository();
        var service = new CardCatalogService(repository);

        var result = await service.SearchAsync(Request("others", "99", "20"));

        Assert.AreEqual(5, result.Page);
        Assert.AreEqual(5, repository.PageRequests.Single().Page);
    }

    [TestMethod]
    public async Task Search_InvalidPageAndPageSize_UseDefaults()
    {
        var repository = Repository();
        var service = new CardCatalogService(repository);

        var result = await service.SearchAsync(Request(page: "-4", pageSize: "1000"));

        Assert.AreEqual(1, result.Page);
        Assert.AreEqual(40, result.PageSize);
        Assert.AreEqual(3, result.TotalPages);
    }

    [TestMethod]
    public async Task Search_NothingFound_SkipsPageQueryAndReturnsSinglePage()
    {
        var repository = Repository(0, 0, 0, 0);
        var service = new CardCatalogService(repository);

        var result = await service.SearchAsync(Request("others", "5"));

        Assert.AreEqual(0, result.Total);
        Assert.AreEqual(1, result.Page);
        Assert.AreEqual(1, result.TotalPages);
        Assert.AreEqual(0, result.Items.Count);
        Assert.AreEqual(1, repository.CountCalls, "Всегда один агрегирующий запрос.");
        Assert.AreEqual(0, repository.PageRequests.Count, "Запрос страницы не нужен, если ничего не найдено.");
    }

    [TestMethod]
    public async Task Search_PerformsAtMostTwoRepositoryCalls()
    {
        var repository = Repository();
        var service = new CardCatalogService(repository);

        var result = await service.SearchAsync(Request("leaders"));

        Assert.AreEqual(1, repository.CountCalls);
        Assert.AreEqual(1, repository.PageRequests.Count);
        Assert.AreEqual(0, repository.OtherCalls, "Каталог не должен загружать все карточки.");
        Assert.AreEqual(2, result.Items.Count);
    }

    // ---------- Нормализация до обращения к БД ----------

    [TestMethod]
    public async Task Search_PassesNormalizedQueryToRepository()
    {
        var repository = Repository();
        var service = new CardCatalogService(repository);

        await service.SearchAsync(Request(
            search: "  REBEL   Trooper ",
            category: "OTHERS",
            values: new Dictionary<string, string[]>
            {
                [CatalogFilterKeys.Type] = new[] { "Unit, Event & Upgrade" },
                [CatalogFilterKeys.Cost] = new[] { "3", "abc" }
            }));

        var query = repository.LastCountQuery!;
        CollectionAssert.AreEqual(new[] { "rebel", "trooper" }, query.SearchTokens.ToArray());
        Assert.AreEqual(CatalogCategory.Others, query.Category);
        Assert.AreEqual(2, query.Filters.Count);
        CollectionAssert.AreEqual(new[] { "Unit, Event & Upgrade" }, query.Filters[0].Values.ToArray());
        CollectionAssert.AreEqual(new[] { "3" }, query.Filters[1].Values.ToArray());
        Assert.IsTrue(query.Filters[1].HasUnmatchableValues);
    }

    [TestMethod]
    public async Task Facets_AreReturnedFromRepository()
    {
        var repository = Repository();
        repository.Facets = new Dictionary<string, string[]> { ["aspect"] = new[] { "Command" } };
        var service = new CardCatalogService(repository);

        var facets = await service.GetFacetsAsync();

        CollectionAssert.AreEqual(new[] { "Command" }, facets["aspect"]);
    }

    [TestMethod]
    public async Task Service_RejectsNullArguments()
    {
        TestAssert.ThrowsException<ArgumentNullException>(() => new CardCatalogService(null!));
        var service = new CardCatalogService(Repository());
        await TestAssert.ThrowsExceptionAsync<ArgumentNullException>(() => service.SearchAsync(null!));
    }

    // ---------- Подставной репозиторий ----------

    private sealed class FakeRepository : ICardRepository
    {
        public CatalogCounts Counts { get; set; } = new();
        public IReadOnlyDictionary<string, string[]> Facets { get; set; } = new Dictionary<string, string[]>();
        public int CountCalls { get; private set; }
        public int OtherCalls { get; private set; }
        public CatalogQuery? LastCountQuery { get; private set; }
        public List<(CatalogQuery Query, int Page)> PageRequests { get; } = new();

        public Task<CatalogCounts> CountCatalogAsync(CatalogQuery query, CancellationToken cancellationToken = default)
        {
            CountCalls++;
            LastCountQuery = query;
            return Task.FromResult(Counts);
        }

        public Task<List<CardApiDto>> GetCatalogPageAsync(CatalogQuery query, int page,
            CancellationToken cancellationToken = default)
        {
            PageRequests.Add((query, page));
            return Task.FromResult(
                new List<CardApiDto> { new() { Id = 1, Title = "A" }, new() { Id = 2, Title = "B" } });
        }

        public Task<IReadOnlyDictionary<string, string[]>> GetCatalogFacetsAsync(
            CancellationToken cancellationToken = default)
        {
            return Task.FromResult(Facets);
        }

        public Task<List<Card>> GetAllAsync()
        {
            return Other<List<Card>>();
        }

        public Task<Card?> GetByIdAsync(int id)
        {
            return Other<Card?>();
        }

        public Task<CardApiDto?> GetCardWithDetailsByIdAsync(int id)
        {
            return Other<CardApiDto?>();
        }

        public Task<List<CardApiDto>> GetCardsWithDetailsAsync()
        {
            return Other<List<CardApiDto>>();
        }

        public Task<int> InsertAsync(Card card)
        {
            return Other<int>();
        }

        public Task<int> UpdateAsync(Card card)
        {
            return Other<int>();
        }

        public Task<int> DeleteAsync(int id)
        {
            return Other<int>();
        }

        private Task<T> Other<T>()
        {
            OtherCalls++;
            throw new NotSupportedException("Каталог не должен вызывать этот метод.");
        }
    }
}