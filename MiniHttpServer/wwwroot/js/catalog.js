export const ASPECTS = ['Vigilance', 'Command', 'Aggression', 'Cunning', 'Heroism', 'Villainy'];
export const RARITIES = ['Common', 'Uncommon', 'Rare', 'Legendary', 'Special'];

export function categoryOf(card) {
    if (card.category) return String(card.category).toLowerCase();

    const types = (card.types ?? []).map(
        type => String(type).trim().toLowerCase()
    );

    if (types.some(type => ['leader', 'leaders'].includes(type))) {
        return 'leader';
    }

    if (types.some(type => ['base', 'bases'].includes(type))) {
        return 'base';
    }

    return 'other';
}

export const FILTER_DEFS = [
    {key: 'aspect', label: 'Aspect', method: true, order: ASPECTS},
    {key: 'type', label: 'Type'},
    {key: 'cost', label: 'Cost', numeric: true},
    {key: 'set', label: 'Set'},
    {key: 'hp', label: 'HP', numeric: true},
    {key: 'power', label: 'Power', numeric: true},
    {key: 'upgradeHp', label: 'Upgrade HP', numeric: true},
    {key: 'upgradePower', label: 'Upgrade Power', numeric: true},
    {key: 'arena', label: 'Arena'},
    {key: 'trait', label: 'Trait', method: true},
    {key: 'keyword', label: 'Keyword', method: true},
    {key: 'rarity', label: 'Rarity', order: RARITIES},
];

// Значения фильтров приходят с сервера (/cards/facets); здесь они только упорядочиваются для показа.
export function optionsFor(def, values) {
    const unique = [...new Set((values ?? []).map(String))];
    if (def.order) {
        return unique.sort((a, b) => {
            const ia = def.order.indexOf(a);
            const ib = def.order.indexOf(b);
            return (ia === -1 ? 99 : ia) - (ib === -1 ? 99 : ib) || a.localeCompare(b);
        });
    }
    if (def.numeric) return unique.sort((a, b) => Number(a) - Number(b));
    return unique.sort((a, b) => a.localeCompare(b));
}

export function emptyFilters() {
    return Object.fromEntries(FILTER_DEFS.map((def) => [def.key, {values: [], method: 'or'}]));
}

export function hasActiveFilters(filters) {
    return FILTER_DEFS.some((def) => (filters[def.key]?.values ?? []).length > 0);
}

export function pageWindow(page, pages, size = 5) {
    const half = Math.floor(size / 2);
    let start = Math.max(1, page - half);
    const end = Math.min(pages, start + size - 1);
    start = Math.max(1, end - size + 1);
    return Array.from({length: end - start + 1}, (_, i) => start + i);
}
