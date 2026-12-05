namespace ORM;

public class CardRepository : ICardRepository
{
    private readonly IOrmContext _db;

    public CardRepository(IOrmContext db)
    {
        _db = db;
    }

    public async Task<List<Card>> GetAllAsync()
    {
        return (await _db.GetAllAsync<Card>("Cards")).ToList();
    }

    public async Task<Card?> GetByIdAsync(int id)
    {
        return await _db.GetByIdAsync<Card>("Cards", id);
    }

    public async Task<CardApiDto?> GetCardWithDetailsByIdAsync(int id)
    {
        var cards = await GetCardsWithDetailsAsync();
        return cards.FirstOrDefault(c => c.Id == id);
    }

    public async Task<List<CardApiDto>> GetCardsWithDetailsAsync()
    {
        var cards = (await _db.GetAllAsync<Card>("Cards")).ToList();
        var cardTypes = (await _db.GetAllAsync<CardType>("CardTypes")).ToList();
        var types = (await _db.GetAllAsync<Type>("Types")).ToList();
        var cardExpansions = (await _db.GetAllAsync<CardExpansion>("CardExpansions")).ToList();
        var expansions = (await _db.GetAllAsync<Expansion>("Expansions")).ToList();
        var cardAspects = (await _db.GetAllAsync<CardAspect>("CardAspects")).ToList();
        var aspects = (await _db.GetAllAsync<Aspect>("Aspects")).ToList();
        var cardKeywords = (await _db.GetAllAsync<CardKeyword>("CardKeywords")).ToList();
        var keywords = (await _db.GetAllAsync<Keyword>("Keywords")).ToList();
        var cardTraits = (await _db.GetAllAsync<CardTrait>("CardTraits")).ToList();
        var traits = (await _db.GetAllAsync<Trait>("Traits")).ToList();

        // Build lookup dictionaries
        var typeById = types.ToDictionary(t => t.Id, t => t.Name);
        var expansionById = expansions.ToDictionary(e => e.Id, e => e);
        var aspectById = aspects.ToDictionary(a => a.Id, a => a.Name);
        var keywordById = keywords.ToDictionary(k => k.Id, k => k.Name);
        var traitById = traits.ToDictionary(t => t.Id, t => t.Name);

        // Types per card (via CardType junction)
        var typesByCard = cardTypes
            .Where(ct => typeById.ContainsKey(ct.TypeId))
            .GroupBy(ct => ct.CardId)
            .ToDictionary(g => g.Key,
                g => g.Select(ct => typeById[ct.TypeId]).Distinct().ToArray());

        // Expansion per card (first/only)
        var expansionByCard = cardExpansions
            .Where(ce => expansionById.ContainsKey(ce.ExpansionId))
            .GroupBy(ce => ce.CardId)
            .ToDictionary(g => g.Key,
                g => expansionById[g.First().ExpansionId]);

        // Aspects per card
        var aspectsByCard = cardAspects
            .Where(ca => aspectById.ContainsKey(ca.AspectId))
            .GroupBy(ca => ca.CardId)
            .ToDictionary(g => g.Key,
                g => g.Select(ca => aspectById[ca.AspectId]).Distinct().ToArray());

        // Keywords per card
        var keywordsByCard = cardKeywords
            .Where(ck => keywordById.ContainsKey(ck.KeywordId))
            .GroupBy(ck => ck.CardId)
            .ToDictionary(g => g.Key,
                g => g.Select(ck => keywordById[ck.KeywordId]).Distinct().ToArray());

        // Traits per card
        var traitsByCard = cardTraits
            .Where(ct => traitById.ContainsKey(ct.TraitId))
            .GroupBy(ct => ct.CardId)
            .ToDictionary(g => g.Key,
                g => g.Select(ct => traitById[ct.TraitId]).Distinct().ToArray());

        return cards.Select(card => new CardApiDto
        {
            Id = card.Id,
            CardNumber = card.CardNumber,
            Title = card.Title,
            Subtitle = card.Subtitle,
            Artist = card.Artist,
            Cost = card.Cost,
            Hp = card.Hp,
            Power = card.Power,
            Unique = card.Unique,
            Hyperspace = card.Hyperspace,
            Showcase = card.Showcase,
            CardUid = card.CardUid,
            SerialCode = card.SerialCode,
            HasFoil = card.HasFoil,
            CardCount = card.CardCount,
            Text = card.Text,
            TextStyled = card.TextStyled,
            DeployBox = card.DeployBox,
            DeployBoxStyled = card.DeployBoxStyled,
            EpicAction = card.EpicAction,
            EpicActionStyled = card.EpicActionStyled,
            Rarity = card.Rarity,
            Arena = card.Arena,
            UpgradePower = card.UpgradePower,
            UpgradeHp = card.UpgradeHp,
            Locale = card.Locale,
            PublishedAt = card.PublishedAt,
            FrontText = CombineFrontText(card),
            BackText = card.DeployBoxStyled,
            CardImageUrl = card.CardImageUrl,
            CardBackImageUrl = card.CardBackImageUrl,
            Types = typesByCard.TryGetValue(card.Id, out var t) ? t : Array.Empty<string>(),
            Aspects = aspectsByCard.TryGetValue(card.Id, out var a) ? a : Array.Empty<string>(),
            Keywords = keywordsByCard.TryGetValue(card.Id, out var k) ? k : Array.Empty<string>(),
            Traits = traitsByCard.TryGetValue(card.Id, out var tr) ? tr : Array.Empty<string>(),
            Set = expansionByCard.TryGetValue(card.Id, out var exp) ? exp.Name : null,
            SetCode = expansionByCard.TryGetValue(card.Id, out var exp2) ? exp2.Code : null,
            SetTotal = card.CardCount
        }).ToList();
    }

    // ---------- Каталог: условия, сортировку, подсчёт и пагинацию выполняет PostgreSQL ----------

    public async Task<CatalogCounts> CountCatalogAsync(CatalogQuery query,
        CancellationToken cancellationToken = default)
    {
        Console.WriteLine("[Repository] начинаю подсчет карточек");
        var rows = await _db.QueryAsync<CatalogCounts>(CatalogSqlBuilder.BuildCountQuery(query), cancellationToken);
        Console.WriteLine("[Repository] получен результат подсчета из ORM");
        return rows.Count > 0 ? rows[0] : new CatalogCounts();
    }

    public async Task<List<CardApiDto>> GetCatalogPageAsync(CatalogQuery query, int page,
        CancellationToken cancellationToken = default)
    {
        Console.WriteLine("[Reposityry] начинаю запрос получения карточек");
        var rows = await _db.QueryAsync<CardApiDto>(CatalogSqlBuilder.BuildPageQuery(query, page), cancellationToken);
        Console.WriteLine($"[Reposityry] из бд поллучил {rows.Count} записей");

        // Поля, которые не являются столбцами таблицы, собираются так же, как в GetCardsWithDetailsAsync().
        foreach (var dto in rows)
        {
            dto.FrontText = CombineFrontText(dto.TextStyled, dto.EpicActionStyled);
            dto.BackText = dto.DeployBoxStyled;
            dto.SetTotal = dto.CardCount;
        }

        Console.WriteLine("[Repository] подготовка результатов к передаче сервису");
        return rows.ToList();
    }

    public async Task<IReadOnlyDictionary<string, string[]>> GetCatalogFacetsAsync(
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.QueryAsync<CatalogFacetRow>(CatalogSqlBuilder.BuildFacetsQuery(), cancellationToken);

        var facets = rows
            .GroupBy(row => row.Key)
            .ToDictionary(
                group => group.Key,
                group => group.Select(row => row.Value).Distinct().ToArray());

        // Все ключи присутствуют в ответе, даже если значений нет.
        foreach (var key in CatalogFilterKeys.All)
            if (!facets.ContainsKey(key))
                facets[key] = Array.Empty<string>();

        return facets;
    }

    public async Task<int> InsertAsync(Card card)
    {
        return await _db.InsertAsync("Cards", card);
    }

    public async Task<int> UpdateAsync(Card card)
    {
        return await _db.UpdateAsync("Cards", card.Id, card);
    }

    public async Task<int> DeleteAsync(int id)
    {
        return await _db.DeleteAsync("Cards", id);
    }

    private static string? CombineFrontText(Card card)
    {
        var parts = new List<string?>();
        if (!string.IsNullOrWhiteSpace(card.TextStyled))
            parts.Add(card.TextStyled);
        if (!string.IsNullOrWhiteSpace(card.EpicActionStyled))
            parts.Add(card.EpicActionStyled);
        return parts.Count > 0 ? string.Concat(parts) : null;
    }

    private static string? CombineFrontText(string? textStyled, string? epicActionStyled)
    {
        var parts = new List<string?>();
        if (!string.IsNullOrWhiteSpace(textStyled))
            parts.Add(textStyled);
        if (!string.IsNullOrWhiteSpace(epicActionStyled))
            parts.Add(epicActionStyled);
        return parts.Count > 0 ? string.Concat(parts) : null;
    }
}