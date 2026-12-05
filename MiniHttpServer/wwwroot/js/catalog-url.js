import {emptyFilters, FILTER_DEFS} from './catalog.js';

/** Значения по умолчанию: в URL попадает только то, что от них отличается. */
export const DEFAULTS = Object.freeze({category: 'leaders', sort: 'number-asc', perPage: 40});

const CATEGORY_KEYS = ['leaders', 'bases', 'others'];
const SORT_KEYS = ['number-asc', 'number-desc', 'name-asc', 'name-desc'];
const PAGE_SIZES = [20, 40, 60];

function appendFilters(params, filters) {
    for (const def of FILTER_DEFS) {
        const entry = filters?.[def.key];
        const values = entry?.values ?? [];
        // Каждое значение - отдельный параметр: значения могут содержать запятые.
        for (const value of values) params.append(def.key, value);
        if (def.method && values.length > 0 && entry?.method === 'and') {
            params.set(`${def.key}Method`, 'and');
        }
    }
}

/** Параметры запроса к /cards/search. Категория передаётся только в режиме Grid (в List вкладок нет). */
export function buildApiParams(state) {
    const params = new URLSearchParams();
    if (state.query) params.set('search', state.query);
    if (state.view === 'grid') params.set('category', state.category);
    params.set('sort', state.sort);
    params.set('page', String(state.page));
    params.set('pageSize', String(state.perPage));
    appendFilters(params, state.filters);
    return params;
}

/** Строка запроса для адресной строки (с ведущим «?» или пустая). Значения по умолчанию опускаются. */
export function buildUrlSearch(state, {cid = null} = {}) {
    const params = new URLSearchParams();
    if (state.query) params.set('search', state.query);
    if (state.category !== DEFAULTS.category) params.set('category', state.category);
    if (state.sort !== DEFAULTS.sort) params.set('sort', state.sort);
    if (state.page > 1) params.set('page', String(state.page));
    if (state.perPage !== DEFAULTS.perPage) params.set('pageSize', String(state.perPage));
    appendFilters(params, state.filters);
    if (cid) params.set('cid', cid);
    const text = params.toString();
    return text ? `?${text}` : '';
}

/** Состояние каталога из адресной строки; любые некорректные значения заменяются значениями по умолчанию. */
export function parseUrlState(search) {
    const params = new URLSearchParams(search);
    const category = params.get('category');
    const sort = params.get('sort');
    const page = Number.parseInt(params.get('page') ?? '', 10);
    const perPage = Number.parseInt(params.get('pageSize') ?? '', 10);

    const filters = emptyFilters();
    for (const def of FILTER_DEFS) {
        const values = [...new Set(params.getAll(def.key).filter((value) => value !== ''))];
        const method = def.method && params.get(`${def.key}Method`) === 'and' ? 'and' : 'or';
        filters[def.key] = {values, method};
    }

    return {
        query: (params.get('search') ?? '').trim(),
        category: CATEGORY_KEYS.includes(category) ? category : DEFAULTS.category,
        sort: SORT_KEYS.includes(sort) ? sort : DEFAULTS.sort,
        page: Number.isFinite(page) && page > 0 ? page : 1,
        perPage: PAGE_SIZES.includes(perPage) ? perPage : DEFAULTS.perPage,
        filters,
    };
}
