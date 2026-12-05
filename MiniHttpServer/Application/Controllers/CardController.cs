using System.Net;
using System.Text.Encodings.Web;
using System.Text.Json;
using Ganss.Xss;
using MiniHttpServer.Security;
using MyFirstHttp.Framework;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Attributes;
using ORM;
using Templater;

namespace MiniHttpServer.Controllers;

[Controller("cards")]
public class CardController : ControllerBase
{
    private readonly CardCatalogService _catalog;
    private readonly ICardRepository _repository;

    public CardController(ICardRepository repository, CardCatalogService? catalog = null)
    {
        _repository = repository ?? throw new ArgumentNullException(nameof(repository));
        _catalog = catalog ?? new CardCatalogService(_repository);
    }

    /// <summary>
    ///     GET / - серверная первая отрисовка каталога. Поиск, фильтры, сортировка и пагинация
    ///     обрабатываются CardCatalogService/PostgreSQL; JavaScript получает те же начальные данные
    ///     и не повторяет запросы при первой загрузке.
    /// </summary>
    [HttpGet("index")]
    public async Task<IActionResult> Index()
    {
        CatalogSearchResult result;
        IReadOnlyDictionary<string, string[]> facets;
        var activeCategory = "leaders";
        CatalogRequest request = new() { Category = "leaders" };
        var normalizedQuery = CatalogQueryNormalizer.Normalize(request);
        var initialDataAvailable = true;

        try
        {
            request = CatalogQueryParser.Parse(Context.Request.Url?.Query);
            if (request.Category is not ("leaders" or "bases" or "others"))
                request = new CatalogRequest
                {
                    Search = request.Search,
                    Category = "leaders",
                    Sort = request.Sort,
                    Page = request.Page,
                    PageSize = request.PageSize,
                    FilterValues = request.FilterValues,
                    FilterMethods = request.FilterMethods
                };
            activeCategory = request.Category!;
            normalizedQuery = CatalogQueryNormalizer.Normalize(request);

            var searchTask = _catalog.SearchAsync(request);
            var facetsTask = _catalog.GetFacetsAsync();
            await Task.WhenAll(searchTask, facetsTask);
            result = await searchTask;
            facets = await facetsTask;
        }
        catch (Exception ex)
        {
            // Если БД недоступна, HTML всё равно отдаётся; клиент попробует загрузить данные через API.
            Console.WriteLine($"[ERROR] SSR GET /: {ex}");
            initialDataAvailable = false;
            result = new CatalogSearchResult
            {
                Items = Array.Empty<CardApiDto>(),
                Total = 0,
                Page = 1,
                PageSize = CatalogQueryNormalizer.DefaultPageSize,
                TotalPages = 1,
                Counts = new CatalogCounts()
            };
            facets = new Dictionary<string, string[]>();
        }

        var initialState = new
        {
            available = initialDataAvailable,
            search = new
            {
                items = result.Items,
                total = result.Total,
                page = result.Page,
                pageSize = result.PageSize,
                totalPages = result.TotalPages,
                categoryCounts = new
                {
                    leaders = result.Counts.Leaders,
                    bases = result.Counts.Bases,
                    others = result.Counts.Others
                }
            },
            facets,
            state = new
            {
                query = request.Search?.Trim() ?? string.Empty,
                category = normalizedQuery.Category?.ToString().ToLowerInvariant() ?? "leaders",
                sort = normalizedQuery.Sort switch
                {
                    CatalogSort.NumberDesc => "number-desc",
                    CatalogSort.NameAsc => "name-asc",
                    CatalogSort.NameDesc => "name-desc",
                    _ => "number-asc"
                },
                page = result.Page,
                perPage = result.PageSize,
                filters = CatalogFilterKeys.All.ToDictionary(
                    key => key,
                    key =>
                    {
                        var values = request.FilterValues.TryGetValue(key, out var selected)
                            ? selected.Where(value => !string.IsNullOrEmpty(value)).Distinct(StringComparer.Ordinal)
                                .ToArray()
                            : Array.Empty<string>();
                        var method = request.FilterMethods.TryGetValue(key, out var selectedMethod)
                                     && string.Equals(selectedMethod, "and", StringComparison.OrdinalIgnoreCase)
                            ? "and"
                            : "or";
                        return new { values, method };
                    })
            }
        };

        var jsonOptions = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            Encoder = JavaScriptEncoder.Default
        };
        var initialStateJson = JsonSerializer.Serialize(initialState, jsonOptions)
            .Replace("$", "\\u0024", StringComparison.Ordinal);

        var model = new
        {
            Cards = result.Items.Select(CardTileViewModel.From).ToList(),
            GalleryHiddenAttribute = new HtmlSafeString(result.Items.Count > 0 ? string.Empty : " hidden"),
            EmptyHiddenAttribute =
                new HtmlSafeString(initialDataAvailable && result.Total == 0 ? string.Empty : " hidden"),
            StatusHiddenAttribute = new HtmlSafeString(initialDataAvailable ? " hidden" : string.Empty),
            LeadersCount = result.Counts.Leaders,
            BasesCount = result.Counts.Bases,
            OthersCount = result.Counts.Others,
            ActiveCategory = activeCategory,
            LeadersTabClass = new HtmlSafeString(activeCategory == "leaders" ? " tabs__btn--active" : string.Empty),
            BasesTabClass = new HtmlSafeString(activeCategory == "bases" ? " tabs__btn--active" : string.Empty),
            OthersTabClass = new HtmlSafeString(activeCategory == "others" ? " tabs__btn--active" : string.Empty),
            LeadersAriaCurrent =
                new HtmlSafeString(activeCategory == "leaders" ? " aria-current=\"page\"" : string.Empty),
            BasesAriaCurrent = new HtmlSafeString(activeCategory == "bases" ? " aria-current=\"page\"" : string.Empty),
            OthersAriaCurrent =
                new HtmlSafeString(activeCategory == "others" ? " aria-current=\"page\"" : string.Empty),
            ResultsLabel = $"Results: {result.Total}",
            InitialStateJson = new HtmlSafeString(initialStateJson)
        };

        return ViewFromWwwroot("index.html", model);
    }

    /// <summary>
    ///     GET /cards/search - поиск, фильтрация, сортировка и пагинация каталога (выполняются в PostgreSQL).
    ///     Параметры: search, category (leaders|bases|others), sort (number-asc|number-desc|name-asc|name-desc),
    ///     page, pageSize (20|40|60), фильтры aspect, type, cost, set, hp, power, upgradeHp, upgradePower, arena,
    ///     trait, keyword, rarity (повторяющиеся параметры) и aspectMethod, traitMethod, keywordMethod (and|or).
    /// </summary>
    [HttpGet("search")]
    public async Task<IActionResult> SearchJson()
    {
        try
        {
            Console.WriteLine("----- Поиск карточек -----");

            var request = CatalogQueryParser.Parse(Context.Request.Url?.Query);
            Console.WriteLine($"[Controller] получен запрос {request.Search}");
            Console.WriteLine("[Controller] передаю в CardCatalogService");

            var result = await _catalog.SearchAsync(request);
            Console.WriteLine($"[Controller] получено карточек {result.Items.Count}");
            Console.WriteLine("[Controller] формирую ответ json");


            return Json(new
            {
                items = result.Items,
                total = result.Total,
                page = result.Page,
                pageSize = result.PageSize,
                totalPages = result.TotalPages,
                categoryCounts = new
                {
                    leaders = result.Counts.Leaders,
                    bases = result.Counts.Bases,
                    others = result.Counts.Others
                }
            });
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR] GET /cards/search: {ex}");
            return Text("Не удалось выполнить поиск карточек.", HttpStatusCode.InternalServerError);
        }
    }

    /// <summary>
    ///     GET /cards/facets - значения фильтров, которые реально встречаются у карточек: { "aspect": [...], "cost": ["2",
    ///     ...], ... }
    /// </summary>
    [HttpGet("facets")]
    public async Task<IActionResult> FacetsJson()
    {
        try
        {
            return Json(await _catalog.GetFacetsAsync());
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR] GET /cards/facets: {ex}");
            return Text("Не удалось получить значения фильтров.", HttpStatusCode.InternalServerError);
        }
    }

    /// <summary>
    ///     GET /cards/api - JSON со всеми картами
    /// </summary>
    [HttpGet("api")]
    public async Task<IActionResult> GetAllJson()
    {
        try
        {
            var cards = await _repository.GetCardsWithDetailsAsync();
            Console.WriteLine($"[DEBUG] Loaded {cards.Count} cards with types");
            return Json(cards);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR] GET /cards/api: {ex}");
            return Text($"ERROR: {ex.Message}", HttpStatusCode.InternalServerError);
        }
    }

    /// <summary>
    ///     GET /cards/api/{id} - JSON карты по ID
    /// </summary>
    [HttpGet("api/{id}")]
    public async Task<IActionResult> GetByIdJson(int id)
    {
        try
        {
            var card = await _repository.GetCardWithDetailsByIdAsync(id);

            if (card is null)
                return Text("Карта не найдена", HttpStatusCode.NotFound);

            return Json(card);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"[ERROR] GET /cards/api/{id}: {ex}");
            return Text($"ERROR: {ex.Message}", HttpStatusCode.InternalServerError);
        }
    }

    /// <summary>
    ///     POST /cards/api - создать карту (тело JSON)
    /// </summary>
    [HttpPost("api")]
    public async Task<IActionResult> CreateJson(string body)
    {
        if (!IsAdmin())
            return Text("Требуется авторизация администратора.",
                HttpStatusCode.Unauthorized);

        var card = JsonSerializer.Deserialize<Card>(body, new JsonSerializerOptions
        {
            PropertyNameCaseInsensitive = true
        });

        if (card is null)
            return Text("Некорректные данные", HttpStatusCode.BadRequest);
        var validationErrors = new List<string>();
        if (card.CardNumber <= 0) validationErrors.Add("CardNumber: must be greater than 0");
        if (string.IsNullOrWhiteSpace(card.Title)) validationErrors.Add("Title: is required");
        else if (card.Title.Length > 200) validationErrors.Add("Title: cannot exceed 200 characters");
        if (string.IsNullOrWhiteSpace(card.Artist)) validationErrors.Add("Artist: is required");
        else if (card.Artist.Length > 100) validationErrors.Add("Artist: cannot exceed 100 characters");
        if (string.IsNullOrWhiteSpace(card.CardUid)) validationErrors.Add("CardUid: is required");
        else if (card.CardUid.Length > 50) validationErrors.Add("CardUid: cannot exceed 50 characters");
        if (!string.IsNullOrWhiteSpace(card.Subtitle) && card.Subtitle.Length > 200)
            validationErrors.Add("Subtitle: cannot exceed 200 characters");
        if (!string.IsNullOrWhiteSpace(card.SerialCode) && card.SerialCode.Length > 20)
            validationErrors.Add("SerialCode: cannot exceed 20 characters");
        if (!string.IsNullOrWhiteSpace(card.Locale) && card.Locale.Length > 10)
            validationErrors.Add("Locale: cannot exceed 10 characters");
        if (!string.IsNullOrWhiteSpace(card.Rarity) && card.Rarity.Length > 60)
            validationErrors.Add("Rarity: cannot exceed 60 characters");
        if (!string.IsNullOrWhiteSpace(card.Arena) && card.Arena.Length > 60)
            validationErrors.Add("Arena: cannot exceed 60 characters");
        if (card.Cost.HasValue && card.Cost.Value < 0) validationErrors.Add("Cost: must be non-negative");
        if (card.Hp.HasValue && card.Hp.Value < 0) validationErrors.Add("Hp: must be non-negative");
        if (card.Power.HasValue && card.Power.Value < 0) validationErrors.Add("Power: must be non-negative");
        if (card.UpgradePower.HasValue && card.UpgradePower.Value < 0)
            validationErrors.Add("UpgradePower: must be non-negative");
        if (card.UpgradeHp.HasValue && card.UpgradeHp.Value < 0)
            validationErrors.Add("UpgradeHp: must be non-negative");
        if (card.CardCount < 1) validationErrors.Add("CardCount: must be at least 1");
        if (validationErrors.Any())
            return Text(string.Join("; ", validationErrors), HttpStatusCode.BadRequest);


        card.Title = SanitizeTitle(card.Title);

        var rowsAffected = await _repository.InsertAsync(card);

        return rowsAffected > 0
            ? Text("Карта создана", HttpStatusCode.Created)
            : Text("Не удалось создать карту", HttpStatusCode.BadRequest);
    }

    /// <summary>
    ///     PUT /cards/api/{id} - обновить карту (Id не в теле)
    /// </summary>
    [HttpPut("api/{id}")]
    public async Task<IActionResult> UpdateJson(int id, string body)
    {
        if (!IsAdmin())
            return Text("Требуется авторизация администратора.",
                HttpStatusCode.Unauthorized);

        var card = JsonSerializer.Deserialize<Card>(body, new JsonSerializerOptions
        {
            PropertyNameCaseInsensitive = true
        });

        if (card is null)
            return Text("Некорректные данные", HttpStatusCode.BadRequest);
        var validationErrors = new List<string>();
        if (card.CardNumber <= 0) validationErrors.Add("CardNumber: must be greater than 0");
        if (string.IsNullOrWhiteSpace(card.Title)) validationErrors.Add("Title: is required");
        else if (card.Title.Length > 200) validationErrors.Add("Title: cannot exceed 200 characters");
        if (string.IsNullOrWhiteSpace(card.Artist)) validationErrors.Add("Artist: is required");
        else if (card.Artist.Length > 100) validationErrors.Add("Artist: cannot exceed 100 characters");
        if (string.IsNullOrWhiteSpace(card.CardUid)) validationErrors.Add("CardUid: is required");
        else if (card.CardUid.Length > 50) validationErrors.Add("CardUid: cannot exceed 50 characters");
        if (!string.IsNullOrWhiteSpace(card.Subtitle) && card.Subtitle.Length > 200)
            validationErrors.Add("Subtitle: cannot exceed 200 characters");
        if (!string.IsNullOrWhiteSpace(card.SerialCode) && card.SerialCode.Length > 20)
            validationErrors.Add("SerialCode: cannot exceed 20 characters");
        if (!string.IsNullOrWhiteSpace(card.Locale) && card.Locale.Length > 10)
            validationErrors.Add("Locale: cannot exceed 10 characters");
        if (!string.IsNullOrWhiteSpace(card.Rarity) && card.Rarity.Length > 60)
            validationErrors.Add("Rarity: cannot exceed 60 characters");
        if (!string.IsNullOrWhiteSpace(card.Arena) && card.Arena.Length > 60)
            validationErrors.Add("Arena: cannot exceed 60 characters");
        if (card.Cost.HasValue && card.Cost.Value < 0) validationErrors.Add("Cost: must be non-negative");
        if (card.Hp.HasValue && card.Hp.Value < 0) validationErrors.Add("Hp: must be non-negative");
        if (card.Power.HasValue && card.Power.Value < 0) validationErrors.Add("Power: must be non-negative");
        if (card.UpgradePower.HasValue && card.UpgradePower.Value < 0)
            validationErrors.Add("UpgradePower: must be non-negative");
        if (card.UpgradeHp.HasValue && card.UpgradeHp.Value < 0)
            validationErrors.Add("UpgradeHp: must be non-negative");
        if (card.CardCount < 1) validationErrors.Add("CardCount: must be at least 1");
        if (validationErrors.Any())
            return Text(string.Join("; ", validationErrors), HttpStatusCode.BadRequest);

        card.Id = id;
        card.Title = SanitizeTitle(card.Title);

        var rowsAffected = await _repository.UpdateAsync(card);

        return rowsAffected > 0
            ? Text("Карта обновлена")
            : Text("Карта не найдена", HttpStatusCode.NotFound);
    }

    /// <summary>
    ///     DELETE /cards/api/{id} - удалить карту
    /// </summary>
    [HttpDelete("api/{id}")]
    public async Task<IActionResult> DeleteJson(int id)
    {
        if (!IsAdmin())
            return Text("Требуется авторизация администратора.",
                HttpStatusCode.Unauthorized);

        var rowsAffected = await _repository.DeleteAsync(id);

        return rowsAffected > 0
            ? Text("Карта удалена")
            : Text("Карта не найдена", HttpStatusCode.NotFound);
    }

    private bool IsAdmin()
    {
        return AdminSession.IsAuthenticated(
            Context.Request.Cookies["admin_session"]?.Value);
    }

    private static string SanitizeTitle(string? html)
    {
        var sanitizer = new HtmlSanitizer();

        sanitizer.AllowedTags.Clear();
        sanitizer.AllowedTags.UnionWith(new[]
        {
            "b", "strong", "i", "em",
            "br", "p", "span",
            "ul", "ol", "li"
        });

        sanitizer.AllowedAttributes.Clear();
        sanitizer.AllowedCssProperties.Clear();

        return sanitizer.Sanitize(html ?? string.Empty);
    }
}