using System.Globalization;
using System.Linq.Expressions;

namespace ORM;

/// <summary>
///     Строит SQL каталога карточек поверх Query Builder: поиск, фильтры, категории, сортировка, пагинация,
///     счётчики и значения фильтров. Ничего не выполняет и ничего не загружает в память:
///     результат - объекты запросов, которые исполняет PostgreSQL через <see cref="IOrmContext.QueryAsync{T}" />.
/// </summary>
/// <remarks>
///     Связанные таблицы подключаются через EXISTS с JOIN внутри подзапроса, поэтому строки карточек не размножаются.
///     Семантика повторяет js/catalog.js: фильтры объединяются по AND, значения одного фильтра по OR
///     (для aspect, trait, keyword возможен режим AND), поиск - подстроки всех слов без учёта регистра.
/// </remarks>
public static class CatalogSqlBuilder
{
    private static readonly ParamExpr TagPattern = Expr.Param("<[^>]*>");
    private static readonly ParamExpr EmptyText = Expr.Param("");
    private static readonly ParamExpr GlobalFlag = Expr.Param("g");
    private static readonly ParamExpr Zero = Expr.Param(0);

    private static readonly Relation AspectRelation = new(
        () => SelectQuery.From<CardAspect>("ca")
            .Join<Aspect>(JoinKind.Inner, "a", Condition.Equal(
                Expr.Col<Aspect>("a", x => x.Id), Expr.Col<CardAspect>("ca", x => x.AspectId)))
            .Where(Condition.Equal(Expr.Col<CardAspect>("ca", x => x.CardId), CardColumn(x => x.Id))),
        () => Expr.Col<Aspect>("a", x => x.Name));

    private static readonly Relation TraitRelation = new(
        () => SelectQuery.From<CardTrait>("ctr")
            .Join<Trait>(JoinKind.Inner, "tr", Condition.Equal(
                Expr.Col<Trait>("tr", x => x.Id), Expr.Col<CardTrait>("ctr", x => x.TraitId)))
            .Where(Condition.Equal(Expr.Col<CardTrait>("ctr", x => x.CardId), CardColumn(x => x.Id))),
        () => Expr.Col<Trait>("tr", x => x.Name));

    private static readonly Relation KeywordRelation = new(
        () => SelectQuery.From<CardKeyword>("ck")
            .Join<Keyword>(JoinKind.Inner, "k", Condition.Equal(
                Expr.Col<Keyword>("k", x => x.Id), Expr.Col<CardKeyword>("ck", x => x.KeywordId)))
            .Where(Condition.Equal(Expr.Col<CardKeyword>("ck", x => x.CardId), CardColumn(x => x.Id))),
        () => Expr.Col<Keyword>("k", x => x.Name));

    private static readonly Relation TypeRelation = new(
        () => SelectQuery.From<CardType>("ct")
            .Join<Type>(JoinKind.Inner, "t", Condition.Equal(
                Expr.Col<Type>("t", x => x.Id), Expr.Col<CardType>("ct", x => x.TypeId)))
            .Where(Condition.Equal(Expr.Col<CardType>("ct", x => x.CardId), CardColumn(x => x.Id))),
        () => Expr.Col<Type>("t", x => x.Name));

    private static readonly Relation SetRelation = new(
        () => SelectQuery.From<CardExpansion>("ce")
            .Join<Expansion>(JoinKind.Inner, "e", Condition.Equal(
                Expr.Col<Expansion>("e", x => x.Id), Expr.Col<CardExpansion>("ce", x => x.ExpansionId)))
            .Where(Condition.Equal(Expr.Col<CardExpansion>("ce", x => x.CardId), CardColumn(x => x.Id))),
        () => Expr.Col<Expansion>("e", x => x.Name));

    private static ColumnExpr CardColumn(Expression<Func<Card, object?>> property)
    {
        return Expr.Col<Card>("c", property);
    }

    //  Публичные запросы 

    /// <summary>
    ///     Один агрегирующий запрос: общее число найденных карточек и разбивка по категориям.
    ///     Колонки: Total, Leaders, Bases, Others (область - все найденные карточки, без учёта выбранной вкладки).
    /// </summary>
    public static SelectQuery BuildCountQuery(CatalogQuery query)
    {
        ArgumentNullException.ThrowIfNull(query);

        return SelectQuery.From<Card>("c")
            .Select(Expr.CountAll(), "Total")
            .Select(Expr.CountAll(CategoryCondition(CatalogCategory.Leaders)), "Leaders")
            .Select(Expr.CountAll(CategoryCondition(CatalogCategory.Bases)), "Bases")
            .Select(Expr.CountAll(CategoryCondition(CatalogCategory.Others)), "Others")
            .Where(Matched(query));
    }

    /// <summary>
    ///     Запрос одной страницы: столбцы карточки, массивы Types/Aspects/Keywords/Traits и Set/SetCode
    ///     (подзапросами в той же выборке), условия, сортировка, LIMIT и OFFSET.
    /// </summary>
    /// <param name="query">Нормализованный запрос.</param>
    /// <param name="page">Номер страницы (с 1), уже приведённый к существующему диапазону.</param>
    public static SelectQuery BuildPageQuery(CatalogQuery query, int page)
    {
        ArgumentNullException.ThrowIfNull(query);
        ArgumentOutOfRangeException.ThrowIfLessThan(page, 1);

        var offset = (long)(page - 1) * query.PageSize;
        if (offset > int.MaxValue)
            throw new ArgumentOutOfRangeException(nameof(page));

        var where = query.Category is { } category
            ? Condition.And(Matched(query), CategoryCondition(category))
            : Matched(query);

        var select = SelectQuery.From<Card>("c")
            .SelectColumns<Card>("c")
            .Select(Expr.ArraySubquery(NamesOfCard(TypeRelation)), "Types")
            .Select(Expr.ArraySubquery(NamesOfCard(AspectRelation)), "Aspects")
            .Select(Expr.ArraySubquery(NamesOfCard(KeywordRelation)), "Keywords")
            .Select(Expr.ArraySubquery(NamesOfCard(TraitRelation)), "Traits")
            .Select(Expr.ScalarSubquery(FirstExpansion(x => x.Name)), "Set")
            .Select(Expr.ScalarSubquery(FirstExpansion(x => x.Code)), "SetCode")
            .Where(where);

        ApplySort(select, query.Sort);

        return select.Limit(query.PageSize).Offset((int)offset);
    }

    /// <summary>
    ///     Один запрос (UNION ALL) со всеми значениями фильтров, которые реально встречаются у карточек.
    ///     Колонки: Key (название фильтра) и Value (всегда text).
    /// </summary>
    public static UnionAllQuery BuildFacetsQuery()
    {
        return UnionAllQuery.Of(
            UsedValues<Aspect, CardAspect>(CatalogFilterKeys.Aspect, "a", "ca",
                x => x.Id, x => x.Name, x => x.CardId, x => x.AspectId),
            UsedValues<Type, CardType>(CatalogFilterKeys.Type, "t", "ct",
                x => x.Id, x => x.Name, x => x.CardId, x => x.TypeId),
            UsedValues<Trait, CardTrait>(CatalogFilterKeys.Trait, "tr", "ctr",
                x => x.Id, x => x.Name, x => x.CardId, x => x.TraitId),
            UsedValues<Keyword, CardKeyword>(CatalogFilterKeys.Keyword, "k", "ck",
                x => x.Id, x => x.Name, x => x.CardId, x => x.KeywordId),
            UsedValues<Expansion, CardExpansion>(CatalogFilterKeys.Set, "e", "ce",
                x => x.Id, x => x.Name, x => x.CardId, x => x.ExpansionId),
            TextColumnValues(CatalogFilterKeys.Arena, x => x.Arena),
            TextColumnValues(CatalogFilterKeys.Rarity, x => x.Rarity),
            NumberColumnValues(CatalogFilterKeys.Cost, x => x.Cost),
            NumberColumnValues(CatalogFilterKeys.Hp, x => x.Hp),
            NumberColumnValues(CatalogFilterKeys.Power, x => x.Power),
            NumberColumnValues(CatalogFilterKeys.UpgradeHp, x => x.UpgradeHp),
            NumberColumnValues(CatalogFilterKeys.UpgradePower, x => x.UpgradePower));
    }

    //  Условия 

    // Все выбранные фильтры и все слова поиска объединяются через AND.
    private static Condition Matched(CatalogQuery query)
    {
        return Condition.And(
            query.Filters.Select(FilterCondition)
                .Concat(query.SearchTokens.Select(TokenCondition))
                .ToArray());
    }

    private static Condition FilterCondition(CatalogFilter filter)
    {
        // Выбрано, но ни одно значение не может совпасть: результат пуст (как в JS), а не «фильтр игнорируется».
        if (filter.Values.Count == 0 || (filter.MatchAll && filter.HasUnmatchableValues))
            return Condition.False;

        return filter.Key switch
        {
            CatalogFilterKeys.Aspect => RelationCondition(AspectRelation, filter),
            CatalogFilterKeys.Trait => RelationCondition(TraitRelation, filter),
            CatalogFilterKeys.Keyword => RelationCondition(KeywordRelation, filter),
            CatalogFilterKeys.Type => AnyOf(TypeRelation, filter.Values),
            CatalogFilterKeys.Set => AnyOf(SetRelation, filter.Values),
            CatalogFilterKeys.Arena => Condition.In(CardColumn(x => x.Arena), filter.Values),
            CatalogFilterKeys.Rarity => Condition.In(CardColumn(x => x.Rarity), filter.Values),
            CatalogFilterKeys.Cost => Condition.In(CardColumn(x => x.Cost), Numbers(filter)),
            CatalogFilterKeys.Hp => Condition.In(CardColumn(x => x.Hp), Numbers(filter)),
            CatalogFilterKeys.Power => Condition.In(CardColumn(x => x.Power), Numbers(filter)),
            CatalogFilterKeys.UpgradeHp => Condition.In(CardColumn(x => x.UpgradeHp), Numbers(filter)),
            CatalogFilterKeys.UpgradePower => Condition.In(CardColumn(x => x.UpgradePower), Numbers(filter)),
            _ => throw new ArgumentException($"Неизвестный фильтр каталога: {filter.Key}.", nameof(filter))
        };
    }

    private static int[] Numbers(CatalogFilter filter)
    {
        return filter.Values
            .Select(value => int.Parse(value, NumberStyles.AllowLeadingSign, CultureInfo.InvariantCulture))
            .ToArray();
    }

    private static Condition RelationCondition(Relation relation, CatalogFilter filter)
    {
        return filter.MatchAll ? AllOf(relation, filter.Values) : AnyOf(relation, filter.Values);
    }

    // OR: у карточки есть хотя бы одно из значений.
    private static Condition AnyOf(Relation relation, IEnumerable<string> values)
    {
        return Condition.Exists(relation.Link()
            .Select(relation.Name())
            .Where(Condition.In(relation.Name(), values)));
    }

    // AND: у карточки есть каждое из значений (по одному EXISTS на значение).
    private static Condition AllOf(Relation relation, IEnumerable<string> values)
    {
        return Condition.And(values
            .Select(value => Condition.Exists(relation.Link()
                .Select(relation.Name())
                .Where(Condition.Equal(relation.Name(), Expr.Param(value)))))
            .ToArray());
    }

    // Слово поиска ищется (без учёта регистра) в названии без тегов, подзаголовке, трейтах, типах и названии сета.
    private static Condition TokenCondition(string token)
    {
        var parameter = Expr.Param(token);
        return Condition.Or(
            Contains(PlainTitle(), parameter),
            Contains(Expr.Coalesce(CardColumn(x => x.Subtitle), EmptyText), parameter),
            Condition.Exists(TraitRelation.Link().Select(TraitRelation.Name())
                .Where(Contains(TraitRelation.Name(), parameter))),
            Condition.Exists(TypeRelation.Link().Select(TypeRelation.Name())
                .Where(Contains(TypeRelation.Name(), parameter))),
            Condition.Exists(SetRelation.Link().Select(SetRelation.Name())
                .Where(Contains(SetRelation.Name(), parameter))));
    }

    // strpos(lower(текст), слово) > 0: слово уже в нижнем регистре, спецсимволы LIKE значения не имеют.
    private static Condition Contains(SqlExpr haystack, ParamExpr token)
    {
        return Condition.Compare(
            Expr.Strpos(Expr.Lower(haystack), token),
            CompareOperator.GreaterThan,
            Zero);
    }

    // Название без HTML-тегов (в JS name - это textContent очищенного titleHtml).
    private static SqlExpr PlainTitle()
    {
        return Expr.RegexpReplace(CardColumn(x => x.Title), TagPattern, EmptyText, GlobalFlag);
    }

    //  Категории 

    private static Condition CategoryCondition(CatalogCategory category)
    {
        return category switch
        {
            CatalogCategory.Leaders => IsLeader(),
            CatalogCategory.Bases => Condition.And(Condition.Not(IsLeader()), IsBase()),
            _ => Condition.And(Condition.Not(IsLeader()), Condition.Not(IsBase()))
        };
    }

    private static Condition IsLeader()
    {
        return HasType("leader", "leaders");
    }

    private static Condition IsBase()
    {
        return HasType("base", "bases");
    }

    private static Condition HasType(params string[] lowerNames)
    {
        return Condition.Exists(TypeRelation.Link()
            .Select(TypeRelation.Name())
            .Where(Condition.In(Expr.Lower(TypeRelation.Name()), lowerNames)));
    }

    //  Страница: массивы, набор, сортировка 

    private static SelectQuery NamesOfCard(Relation relation)
    {
        return relation.Link().Select(relation.Name()).OrderBy(relation.Name());
    }

    // Первый сет карточки: с наименьшим Id.
    private static SelectQuery FirstExpansion(Expression<Func<Expansion, object?>> column)
    {
        return SetRelation.Link()
            .Select(Expr.Col<Expansion>("e", column))
            .OrderBy(Expr.Col<Expansion>("e", x => x.Id))
            .Limit(1);
    }

    private static SqlExpr SetCodeForSort()
    {
        return Expr.Coalesce(Expr.ScalarSubquery(FirstExpansion(x => x.Code)), EmptyText);
    }

    private static void ApplySort(SelectQuery select, CatalogSort sort)
    {
        var number = CardColumn(x => x.CardNumber);

        switch (sort)
        {
            case CatalogSort.NumberDesc:
                select.OrderBy(number, SortDirection.Descending)
                    .OrderBy(SetCodeForSort(), SortDirection.Descending);
                break;
            case CatalogSort.NameAsc:
                select.OrderBy(Expr.Lower(PlainTitle()))
                    .OrderBy(number)
                    .OrderBy(SetCodeForSort());
                break;
            case CatalogSort.NameDesc:
                select.OrderBy(Expr.Lower(PlainTitle()), SortDirection.Descending)
                    .OrderBy(number)
                    .OrderBy(SetCodeForSort());
                break;
            default:
                select.OrderBy(number).OrderBy(SetCodeForSort());
                break;
        }

        select.OrderBy(CardColumn(x => x.Id));
    }

    //  Значения фильтров 

    private static SelectQuery KeyedValues(SelectQuery from, string key, SqlExpr value)
    {
        return from.Distinct()
            .Select(Expr.Param(key), "Key")
            .Select(Expr.CastText(value), "Value");
    }

    // Значения справочника, которые используются хотя бы одной карточкой.
    private static SelectQuery UsedValues<TModel, TLink>(
        string key,
        string modelAlias,
        string linkAlias,
        Expression<Func<TModel, object?>> id,
        Expression<Func<TModel, object?>> name,
        Expression<Func<TLink, object?>> linkCardId,
        Expression<Func<TLink, object?>> linkModelId)
        where TModel : class
        where TLink : class
    {
        return KeyedValues(SelectQuery.From<TModel>(modelAlias), key, Expr.Col(modelAlias, name))
            .Where(Condition.Exists(SelectQuery.From<TLink>(linkAlias)
                .Select(Expr.Col(linkAlias, linkCardId))
                .Where(Condition.Equal(Expr.Col(linkAlias, linkModelId), Expr.Col(modelAlias, id)))));
    }

    private static SelectQuery TextColumnValues(string key, Expression<Func<Card, object?>> column)
    {
        return KeyedValues(SelectQuery.From<Card>("c"), key, CardColumn(column))
            .Where(Condition.And(
                Condition.IsNotNull(CardColumn(column)),
                Condition.Compare(CardColumn(column), CompareOperator.NotEqual, EmptyText)));
    }

    private static SelectQuery NumberColumnValues(string key, Expression<Func<Card, object?>> column)
    {
        return KeyedValues(SelectQuery.From<Card>("c"), key, CardColumn(column))
            .Where(Condition.IsNotNull(CardColumn(column)));
    }

    //  Связанные таблицы 

    /// <summary>Связь «карточка - справочник»: подзапрос по таблице-связке с JOIN на справочник.</summary>
    private sealed class Relation
    {
        public Relation(Func<SelectQuery> link, Func<SqlExpr> name)
        {
            Link = link;
            Name = name;
        }

        /// <summary>Новый подзапрос (FROM связка JOIN справочник WHERE связка.CardId = c.Id) без списка столбцов.</summary>
        public Func<SelectQuery> Link { get; }

        /// <summary>Столбец с названием значения в справочнике.</summary>
        public Func<SqlExpr> Name { get; }
    }
}