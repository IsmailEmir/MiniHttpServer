using System.Net;
using System.Net.Sockets;
using System.Text.Json;
using MiniHttpServer.Controllers;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Handlers;
using MyFirstHttp.Framework.Registry;
using ORM;

/// <summary>
///     HTTP-слой каталога: разбор query-параметров и ответы /cards/search и /cards/facets.
///     БД не нужна: репозиторий подменён, проверяется то, что контроллер передаёт сервису и что возвращает клиенту.
/// </summary>
[TestClass]
public class CatalogEndpointTests
{
    // ---------- Разбор query-параметров ----------

    [TestMethod]
    public void Parse_RepeatedParameters_AreSeparateValues()
    {
        var request = CatalogQueryParser.Parse("?aspect=Vigilance&aspect=Command&cost=2&cost=3");

        CollectionAssert.AreEqual(new[] { "Vigilance", "Command" }, request.FilterValues["aspect"]);
        CollectionAssert.AreEqual(new[] { "2", "3" }, request.FilterValues["cost"]);
    }

    [TestMethod]
    public void Parse_ValueWithCommaAndAmpersand_IsNotSplit()
    {
        var request = CatalogQueryParser.Parse("?type=Unit%2C%20Event%20%26%20Upgrade&type=Leader");

        CollectionAssert.AreEqual(new[] { "Unit, Event & Upgrade", "Leader" }, request.FilterValues["type"]);
    }

    [TestMethod]
    public void Parse_PlusIsSpaceAndPercentEncodingIsDecodedAsUtf8()
    {
        Assert.AreEqual("rebel trooper", CatalogQueryParser.Parse("?search=rebel+trooper").Search);
        Assert.AreEqual("Padmé", CatalogQueryParser.Parse("?search=Padm%C3%A9").Search);
    }

    [TestMethod]
    public void Parse_QuestionMarkIsOptionalAndKeysAreCaseInsensitive()
    {
        var request = CatalogQueryParser.Parse("ASPECT=A&upgradehp=3&UpgradeHp=4&PageSize=20");

        CollectionAssert.AreEqual(new[] { "A" }, request.FilterValues["aspect"]);
        CollectionAssert.AreEquivalent(new[] { "3", "4" }, request.FilterValues["upgradeHp"]);
        Assert.AreEqual("20", request.PageSize);
    }

    [TestMethod]
    public void Parse_Methods_AreReadOnlyForFiltersThatSupportThem()
    {
        var request = CatalogQueryParser.Parse("?aspectMethod=and&traitMethod=OR&typeMethod=and");

        Assert.AreEqual("and", request.FilterMethods["aspect"]);
        Assert.AreEqual("OR", request.FilterMethods["trait"]);
        Assert.IsFalse(request.FilterMethods.ContainsKey("type"));
    }

    [TestMethod]
    public void Parse_RepeatedSingleValuedParameter_UsesFirstValueInsteadOfJoiningWithComma()
    {
        var request = CatalogQueryParser.Parse("?page=2&page=3&sort=name-asc&sort=name-desc");

        Assert.AreEqual("2", request.Page);
        Assert.AreEqual("name-asc", request.Sort);
    }

    [TestMethod]
    public void Parse_EmptyAndMissingQuery_GiveEmptyRequest()
    {
        foreach (var query in new[] { null, "", "?" })
        {
            var request = CatalogQueryParser.Parse(query);

            Assert.IsNull(request.Search);
            Assert.IsNull(request.Page);
            Assert.AreEqual(0, request.FilterValues.Count);
        }
    }

    [TestMethod]
    public void Parse_GarbageQuery_DoesNotThrowAndUnknownKeysAreIgnored()
    {
        var request = CatalogQueryParser.Parse("?%zz=1&&=&aspect&foo=bar&cost=%E0%A4%A&unknown=1&unknown=2");

        Assert.IsFalse(request.FilterValues.ContainsKey("unknown"));
        Assert.IsFalse(request.FilterValues.ContainsKey("foo"));
    }

    [TestMethod]
    public void ParseThenNormalize_RemovesDuplicatesAndInvalidValues()
    {
        var query = CatalogQueryNormalizer.Normalize(
            CatalogQueryParser.Parse("?cost=3&cost=3&cost=abc&pageSize=60&page=0&category=OTHERS"));

        Assert.AreEqual(60, query.PageSize);
        Assert.AreEqual(1, query.Page);
        Assert.AreEqual(CatalogCategory.Others, query.Category);
        CollectionAssert.AreEqual(new[] { "3" }, query.Filters.Single().Values.ToArray());
        Assert.IsTrue(query.Filters.Single().HasUnmatchableValues);
    }

    // ---------- /cards/search ----------

    [TestMethod]
    public async Task SearchEndpoint_PassesAllParametersToTheServiceAndReturnsPageWithCounters()
    {
        var repository = new FakeRepository
            { Counts = new CatalogCounts { Total = 50, Leaders = 5, Bases = 5, Others = 40 } };

        var (status, body) = await GetAsync(repository, "search",
            "/cards/search?aspect=Vigilance&aspect=Command&aspectMethod=and&type=Unit%2C%20Event%20%26%20Upgrade" +
            "&cost=3&cost=4&sort=name-desc&page=2&pageSize=20&category=others&search=Rebel%20Trooper");

        Assert.AreEqual(HttpStatusCode.OK, status);

        var query = repository.LastQuery!;
        Assert.AreEqual(CatalogCategory.Others, query.Category);
        Assert.AreEqual(CatalogSort.NameDesc, query.Sort);
        Assert.AreEqual(20, query.PageSize);
        CollectionAssert.AreEqual(new[] { "rebel", "trooper" }, query.SearchTokens.ToArray());
        var filters = query.Filters.ToDictionary(f => f.Key);
        CollectionAssert.AreEqual(new[] { "Vigilance", "Command" }, filters["aspect"].Values.ToArray());
        Assert.IsTrue(filters["aspect"].MatchAll);
        CollectionAssert.AreEqual(new[] { "Unit, Event & Upgrade" }, filters["type"].Values.ToArray());
        CollectionAssert.AreEqual(new[] { "3", "4" }, filters["cost"].Values.ToArray());
        Assert.AreEqual(2, repository.LastPage);

        using var json = JsonDocument.Parse(body);
        var root = json.RootElement;
        Assert.AreEqual(40, root.GetProperty("total").GetInt32());
        Assert.AreEqual(2, root.GetProperty("page").GetInt32());
        Assert.AreEqual(20, root.GetProperty("pageSize").GetInt32());
        Assert.AreEqual(2, root.GetProperty("totalPages").GetInt32());
        Assert.AreEqual(5, root.GetProperty("categoryCounts").GetProperty("leaders").GetInt32());
        Assert.AreEqual(5, root.GetProperty("categoryCounts").GetProperty("bases").GetInt32());
        Assert.AreEqual(40, root.GetProperty("categoryCounts").GetProperty("others").GetInt32());
        Assert.AreEqual(2, root.GetProperty("items").GetArrayLength());
        Assert.AreEqual("A", root.GetProperty("items")[0].GetProperty("title").GetString());
    }

    [TestMethod]
    public async Task SearchEndpoint_InvalidParameters_AreNormalizedInsteadOfFailing()
    {
        var repository = new FakeRepository
            { Counts = new CatalogCounts { Total = 100, Leaders = 10, Bases = 5, Others = 85 } };

        var (status, body) = await GetAsync(repository, "search",
            "/cards/search?page=abc&pageSize=999&sort=hack&category=zzz&cost=abc&aspect=");

        Assert.AreEqual(HttpStatusCode.OK, status);
        using var json = JsonDocument.Parse(body);
        Assert.AreEqual(1, json.RootElement.GetProperty("page").GetInt32());
        Assert.AreEqual(40, json.RootElement.GetProperty("pageSize").GetInt32());
        Assert.AreEqual(3, json.RootElement.GetProperty("totalPages").GetInt32());
        Assert.AreEqual(CatalogSort.NumberAsc, repository.LastQuery!.Sort);
        Assert.IsNull(repository.LastQuery.Category);
        Assert.AreEqual(1, repository.LastQuery.Filters.Count,
            "Пустой aspect не считается выбранным, cost=abc остаётся фильтром без значений.");
    }

    [TestMethod]
    public async Task SearchEndpoint_NothingFound_ReturnsEmptyItemsAndOnePage()
    {
        var repository = new FakeRepository { Counts = new CatalogCounts() };

        var (status, body) = await GetAsync(repository, "search", "/cards/search?search=nothing&page=7");

        Assert.AreEqual(HttpStatusCode.OK, status);
        using var json = JsonDocument.Parse(body);
        Assert.AreEqual(0, json.RootElement.GetProperty("total").GetInt32());
        Assert.AreEqual(1, json.RootElement.GetProperty("page").GetInt32());
        Assert.AreEqual(1, json.RootElement.GetProperty("totalPages").GetInt32());
        Assert.AreEqual(0, json.RootElement.GetProperty("items").GetArrayLength());
        Assert.AreEqual(0, repository.PageCalls);
    }

    [TestMethod]
    public async Task SearchEndpoint_RepositoryFailure_Returns500WithoutLeakingDetails()
    {
        var repository = new FakeRepository { FailWith = new InvalidOperationException("secret connection details") };

        var (status, body) = await GetAsync(repository, "search", "/cards/search");

        Assert.AreEqual(HttpStatusCode.InternalServerError, status);
        Assert.IsFalse(body.Contains("secret"), "Подробности ошибки не должны попадать клиенту.");
    }

    // ---------- /cards/facets ----------

    [TestMethod]
    public async Task FacetsEndpoint_ReturnsValuesByFilterKey()
    {
        var repository = new FakeRepository
        {
            Facets = new Dictionary<string, string[]>
            {
                ["aspect"] = new[] { "Command", "Vigilance" },
                ["type"] = new[] { "Unit, Event & Upgrade" },
                ["cost"] = new[] { "1", "2" },
                ["upgradeHp"] = Array.Empty<string>()
            }
        };

        var (status, body) = await GetAsync(repository, "facets", "/cards/facets");

        Assert.AreEqual(HttpStatusCode.OK, status);
        using var json = JsonDocument.Parse(body);
        var root = json.RootElement;
        Assert.AreEqual(2, root.GetProperty("aspect").GetArrayLength());
        Assert.AreEqual("Unit, Event & Upgrade", root.GetProperty("type")[0].GetString());
        Assert.AreEqual("1", root.GetProperty("cost")[0].GetString());
        Assert.AreEqual(0, root.GetProperty("upgradeHp").GetArrayLength());
    }

    [TestMethod]
    public async Task FacetsEndpoint_RepositoryFailure_Returns500()
    {
        var repository = new FakeRepository { FailWith = new InvalidOperationException("secret") };

        var (status, body) = await GetAsync(repository, "facets", "/cards/facets");

        Assert.AreEqual(HttpStatusCode.InternalServerError, status);
        Assert.IsFalse(body.Contains("secret"));
    }

    // ---------- Вспомогательное ----------

    private static async Task<(HttpStatusCode Status, string Body)> GetAsync(FakeRepository repository, string action,
        string pathAndQuery)
    {
        var controller = new CardController(repository);
        var method = typeof(CardController).GetMethod(action == "search"
            ? nameof(CardController.SearchJson)
            : nameof(CardController.FacetsJson))!;
        var registry = new FixedRegistry(new ActionDescriptor(method, "GET", controller, action), action);

        using var portReservation = new TcpListener(IPAddress.Loopback, 0);
        portReservation.Start();
        var port = ((IPEndPoint)portReservation.LocalEndpoint).Port;
        portReservation.Stop();

        using var listener = new HttpListener();
        listener.Prefixes.Add($"http://127.0.0.1:{port}/");
        listener.Start();
        var contextTask = listener.GetContextAsync();
        using var client = new HttpClient();
        var responseTask = client.GetAsync($"http://127.0.0.1:{port}{pathAndQuery}");
        var context = await contextTask.WaitAsync(TimeSpan.FromSeconds(5));

        await new ControllerHandler(registry, new NotFoundHandler()).HandleAsync(context);

        using var response = await responseTask.WaitAsync(TimeSpan.FromSeconds(5));
        return (response.StatusCode, await response.Content.ReadAsStringAsync());
    }

    private sealed class FixedRegistry : IControllerRegistry
    {
        private readonly string _action;
        private readonly ActionDescriptor _descriptor;

        public FixedRegistry(ActionDescriptor descriptor, string action)
        {
            _descriptor = descriptor;
            _action = action;
        }

        public bool HasRoute(string route)
        {
            return route == "cards";
        }

        public bool HasAction(string route, string[] actionSegments)
        {
            return route == "cards" && actionSegments.Length == 1 && actionSegments[0] == _action;
        }

        public bool TryResolve(string route, string[] actionSegments, string verb,
            out ActionDescriptor descriptor, out IReadOnlyDictionary<string, string> routeValues)
        {
            routeValues = new Dictionary<string, string>();
            descriptor = _descriptor;
            return route == "cards" && verb == "GET" && actionSegments.Length == 1 && actionSegments[0] == _action;
        }
    }

    private sealed class FakeRepository : ICardRepository
    {
        public CatalogCounts Counts { get; set; } = new();
        public IReadOnlyDictionary<string, string[]> Facets { get; set; } = new Dictionary<string, string[]>();
        public Exception? FailWith { get; set; }
        public CatalogQuery? LastQuery { get; private set; }
        public int LastPage { get; private set; }
        public int PageCalls { get; private set; }

        public Task<CatalogCounts> CountCatalogAsync(CatalogQuery query, CancellationToken cancellationToken = default)
        {
            if (FailWith is not null) throw FailWith;
            LastQuery = query;
            return Task.FromResult(Counts);
        }

        public Task<List<CardApiDto>> GetCatalogPageAsync(CatalogQuery query, int page,
            CancellationToken cancellationToken = default)
        {
            PageCalls++;
            LastPage = page;
            return Task.FromResult(
                new List<CardApiDto> { new() { Id = 1, Title = "A" }, new() { Id = 2, Title = "B" } });
        }

        public Task<IReadOnlyDictionary<string, string[]>> GetCatalogFacetsAsync(
            CancellationToken cancellationToken = default)
        {
            if (FailWith is not null) throw FailWith;
            return Task.FromResult(Facets);
        }

        public Task<List<Card>> GetAllAsync()
        {
            throw new NotSupportedException();
        }

        public Task<Card?> GetByIdAsync(int id)
        {
            throw new NotSupportedException();
        }

        public Task<CardApiDto?> GetCardWithDetailsByIdAsync(int id)
        {
            throw new NotSupportedException();
        }

        public Task<List<CardApiDto>> GetCardsWithDetailsAsync()
        {
            throw new NotSupportedException();
        }

        public Task<int> InsertAsync(Card card)
        {
            throw new NotSupportedException();
        }

        public Task<int> UpdateAsync(Card card)
        {
            throw new NotSupportedException();
        }

        public Task<int> DeleteAsync(int id)
        {
            throw new NotSupportedException();
        }
    }
}