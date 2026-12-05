import {sanitize} from './sanitize.js';

export const CARDS_URL = '/cards/api';
export const SEARCH_URL = '/cards/search';
export const FACETS_URL = '/cards/facets';

function normalize(card) {
    const titleHtml = card.title ?? card.name ?? '';
    const titleContainer = document.createElement('div');
    titleContainer.innerHTML = sanitize(titleHtml);
    const plainTitle = titleContainer.textContent ?? '';

    return {
        cid: String(card.id ?? card.cid ?? ''),

        name: plainTitle,
        titleHtml: titleHtml,
        subtitle: card.subtitle ?? '',

        image: card.cardImageUrl ?? card.image ?? '',
        backImage: card.cardBackImageUrl ?? card.backImage ?? '',

        cost: card.cost ?? null,
        hp: card.hp ?? null,
        power: card.power ?? null,
        artist: card.artist ?? '',
        number: card.cardNumber ?? card.number ?? '',

        types: card.types ?? [],
        aspects: card.aspects ?? [],
        traits: card.traits ?? [],
        keywords: card.keywords ?? [],
        rulings: card.rulings ?? [],
        variants: card.variants ?? [],

        set: card.set ?? '',
        setCode: card.setCode ?? '',
        setTotal: card.setTotal ?? null,
        rarity: card.rarity ?? '',
        arena: card.arena ?? '',
        upgradeHp: card.upgradeHp ?? null,
        upgradePower: card.upgradePower ?? null,

        frontText: card.frontText ?? card.text ?? '',
        backText: card.backText ?? '',

        serialCode: card.serialCode ?? '',
        unique: card.unique ?? false,
        hyperspace: card.hyperspace ?? false,
        showcase: card.showcase ?? false,
        hasFoil: card.hasFoil ?? false,
        cardCount: card.cardCount ?? 1,

        ...card,
    };
}

export async function loadCard(id) {
    const response = await fetch(`${CARDS_URL}/${encodeURIComponent(id)}`, {
        headers: {Accept: 'application/json'},
    });

    if (!response.ok) {
        throw new Error(`Failed to load card ${id}: HTTP ${response.status}`);
    }

    return normalize(await response.json());
}

async function getJson(url, signal) {
    const response = await fetch(url, {headers: {Accept: 'application/json'}, signal});

    if (!response.ok) {
        throw new Error(`Request failed: ${url} (HTTP ${response.status})`);
    }

    return response.json();
}

/**
 * Поиск, фильтрация, сортировка и пагинация выполняются на сервере (PostgreSQL).
 * Возвращает только запрошенную страницу и счётчики.
 */
export function normalizeSearchPayload(payload) {
    const counts = payload?.categoryCounts ?? {};

    return {
        items: (payload?.items ?? []).map(normalize),
        total: payload?.total ?? 0,
        page: payload?.page ?? 1,
        pageSize: payload?.pageSize ?? 40,
        totalPages: payload?.totalPages ?? 1,
        categoryCounts: {
            leaders: counts.leaders ?? 0,
            bases: counts.bases ?? 0,
            others: counts.others ?? 0,
        },
    };
}

export async function searchCards(params, {signal} = {}) {
    const payload = await getJson(`${SEARCH_URL}?${params}`, signal);
    return normalizeSearchPayload(payload);
}

/** Значения фильтров, которые встречаются у карточек: { aspect: [...], cost: ['2', ...], ... }. */
export function loadFacets({signal} = {}) {
    return getJson(FACETS_URL, signal);
}
