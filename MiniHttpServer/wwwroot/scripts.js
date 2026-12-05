import {initChrome} from './js/chrome.js';
import {loadCard, loadFacets, normalizeSearchPayload, searchCards} from './js/cards-api.js';
import {emptyFilters, pageWindow} from './js/catalog.js';
import {buildApiParams, buildUrlSearch, parseUrlState} from './js/catalog-url.js';
import {enhanceSelect} from './js/custom-select.js';
import {renderGrid, renderList} from './js/views.js';
import {createFiltersPanel} from './js/filters-panel.js';
import {createCardModal} from './js/card-modal.js';

const $ = (selector, root = document) => root.querySelector(selector);

const CHEVRON_LEFT =
    '<svg name="chevronLeft" fill="none" width="14" height="14" viewBox="0 0 320 512" class="pagination__arrow"><path d="M9.4 233.4c-12.5 12.5-12.5 32.8 0 45.3l192 192c12.5 12.5 32.8 12.5 45.3 0s12.5-32.8 0-45.3L77.3 256 246.6 86.6c12.5-12.5 12.5-32.8 0-45.3s-32.8-12.5-45.3 0l-192 192z"></path></svg>';
const CHEVRON_RIGHT =
    '<svg name="chevronRight" fill="none" width="14" height="14" viewBox="0 0 320 512" class="pagination__arrow"><path d="M310.6 233.4c12.5 12.5 12.5 32.8 0 45.3l-192 192c-12.5 12.5-32.8 12.5-45.3 0s-12.5-32.8 0-45.3L242.7 256 73.4 86.6c-12.5-12.5-12.5-32.8 0-45.3s32.8-12.5 45.3 0l192 192z"></path></svg>';

const els = {
    header: $('.header__search'),
    search: $('#search'),
    sort: $('#sort'),
    filtersBtn: $('#filters-btn'),
    drawer: $('#filters-drawer'),
    viewBtns: document.querySelectorAll('.view-btn[data-view]'),
    tabs: $('.tabs'),
    tabBtns: document.querySelectorAll('.tabs__btn[data-category]'),
    categorySelect: $('#category-select'),
    gallery: $('#gallery-list'),
    table: $('#card-table'),
    status: $('#status'),
    empty: $('#empty'),
    emptyReset: $('#empty-reset'),
    pagination: $('.pagination'),
    pageNumbers: $('#pagination-numbers'),
    results: $('#results-count'),
    gotoInput: $('#goto-page'),
    perPage: $('#per-page'),
    popup: $('#card-popup'),
};

const state = {
    cards: [], // карточки текущей страницы, полученные с сервера (кэш для модального окна)
    view: 'grid',
    category: 'leaders',
    query: '',
    sort: els.sort?.value ?? 'number-asc',
    filters: emptyFilters(),
    page: 1,
    perPage: Number(els.perPage?.value ?? 40),
};

let filtersPanel = null;
let facets = null; // значения фильтров: загружаются один раз
let controller = null; // AbortController текущего запроса
let requestSeq = 0; // номер запроса: ответы устаревших запросов игнорируются
let inflightKey = null; // параметры запроса, который выполняется сейчас
let appliedKey = null; // параметры последнего применённого ответа
let lastKind = 'init'; // тип последней записи в историю браузера
let pendingPatch = null; // изменения поиска и фильтров, ожидающие debounce
let pendingKind = 'filters';
let debounceTimer = null;
const DEBOUNCE_MS = 300;
const modal = createCardModal(els.popup);

function updateTabs(counts) {
    els.tabBtns.forEach((btn) => {
        const key = btn.dataset.category;
        const active = key === state.category;
        btn.classList.toggle('tabs__btn--active', active);
        if (active) btn.setAttribute('aria-current', 'page');
        else btn.removeAttribute('aria-current');
        $('.tabs__count', btn).textContent = counts[key];
    });

    if (els.categorySelect) {
        [...els.categorySelect.options].forEach((opt) => {
            const label = {leaders: 'Leaders', bases: 'Bases', others: 'Units, Events & Upgrades'}[opt.value];
            opt.textContent = `${label} (${counts[opt.value]})`;
        });
        els.categorySelect.value = state.category;
        els.categorySelect._cs?.refresh();
    }
}

function renderPagination({page, pages, total}) {
    els.results.textContent = `Results: ${total}`;
    els.pagination.hidden = total === 0;
    els.gotoInput.max = String(pages);

    const buttons = [];
    buttons.push(
        `<button type="button" id="pagination__move-back" class="pagination__btn${
            page === 1 ? ' pagination__btn--disabled' : ''
        }" data-page="${page - 1}" aria-label="Previous page"${page === 1 ? ' disabled' : ''}>${CHEVRON_LEFT.replace(
            'class="pagination__arrow"',
            `class="pagination__arrow${page === 1 ? ' pagination__arrow--disabled' : ''}"`
        )}</button>`
    );
    pageWindow(page, pages).forEach((n) => {
        buttons.push(
            `<button type="button" class="pagination__btn${n === page ? ' pagination__btn--active' : ''}" data-page="${n}"${
                n === page ? ' aria-current="page"' : ''
            }>${n}</button>`
        );
    });
    buttons.push(
        `<button type="button" id="pagination__move-forward" class="pagination__btn${
            page === pages ? ' pagination__btn--disabled' : ''
        }" data-page="${page + 1}" aria-label="Next page"${page === pages ? ' disabled' : ''}>${CHEVRON_RIGHT.replace(
            'class="pagination__arrow"',
            `class="pagination__arrow${page === pages ? ' pagination__arrow--disabled' : ''}"`
        )}</button>`
    );
    els.pageNumbers.innerHTML = buttons.join('');
}

// Отрисовка только того, что вернул сервер: карточки текущей страницы, счётчики и пагинация.
function paint(data, {preserveSsrCards = false} = {}) {
    state.cards = data.items;
    state.page = data.page;
    updateTabs(data.categoryCounts);

    const isGrid = state.view === 'grid';

    els.status.hidden = true;
    els.tabs.hidden = !isGrid;
    els.gallery.hidden = !isGrid || data.total === 0;
    els.table.hidden = isGrid || data.total === 0;
    els.empty.hidden = data.total !== 0;

    if (isGrid) {
        if (!preserveSsrCards) renderGrid(els.gallery, data.items);
    } else {
        renderList(els.table, data.items);
    }

    renderPagination({page: data.page, pages: data.totalPages, total: data.total});
    els.viewBtns.forEach((btn) => btn.setAttribute('aria-pressed', String(btn.dataset.view === state.view)));
}

// Записывает состояние каталога в адресную строку; cid открытой карточки сохраняется.
function commitUrl(kind) {
    if (kind === 'none') return;

    const cid = new URLSearchParams(location.search).get('cid');
    const next = `${location.pathname}${buildUrlSearch(state, {cid})}`;
    if (next === `${location.pathname}${location.search}`) {
        lastKind = kind;
        return;
    }

    // Подряд идущие правки поиска склеиваются в одну запись истории, остальные изменения - отдельные записи.
    const replace = kind === 'init' || (kind === 'search' && lastKind === 'search');
    if (replace) history.replaceState({catalog: true}, '', next);
    else history.pushState({catalog: true}, '', next);
    lastKind = kind;
}

// Запрашивает у сервера результат для текущего состояния. Повторный запрос с теми же
// параметрами не отправляется, предыдущий незавершённый запрос отменяется.
async function load(kind = 'nav') {
    const params = buildApiParams(state);
    const key = params.toString();

    if (key === inflightKey || (inflightKey === null && key === appliedKey)) return;

    controller?.abort();
    controller = new AbortController();
    const seq = ++requestSeq;
    inflightKey = key;

    if (appliedKey === null) {
        els.status.hidden = false;
        els.status.textContent = 'Loading cards…';
    }

    try {
        const data = await searchCards(params, {signal: controller.signal});
        if (seq !== requestSeq) return;

        inflightKey = null;
        paint(data);
        // Сервер мог привести номер страницы к допустимому: фиксируем фактическое состояние.
        appliedKey = buildApiParams(state).toString();
        commitUrl(kind);
    } catch (error) {
        if (error?.name === 'AbortError' || seq !== requestSeq) return;
        inflightKey = null;
        showError(error, () => {
            appliedKey = null;
            load(kind);
        });
    }
}

// Применяет отложенные правки поиска и фильтров к состоянию.
function flushPendingIntoState() {
    clearTimeout(debounceTimer);
    if (!pendingPatch) return;
    Object.assign(state, pendingPatch);
    pendingPatch = null;
}

function update(patch = {}, {resetPage = true, kind = 'nav'} = {}) {
    flushPendingIntoState();
    Object.assign(state, patch);
    if (resetPage) state.page = 1;
    load(kind);
}

// Поиск и фильтры применяются с задержкой: быстрые изменения объединяются в один запрос.
function scheduleUpdate(patch, kind) {
    pendingPatch = {...(pendingPatch ?? {}), ...patch};
    pendingKind = kind;
    clearTimeout(debounceTimer);
    debounceTimer = setTimeout(flushPending, DEBOUNCE_MS);
}

function flushPending() {
    clearTimeout(debounceTimer);
    if (!pendingPatch) return;
    update({}, {kind: pendingKind});
}

// Переносит состояние в элементы управления (при загрузке из URL и при «Назад»/«Вперёд»). Вкладки обновляются в paint().
function applyStateToControls() {
    els.search.value = state.query;
    els.sort.value = state.sort;
    els.sort._cs?.sync();
    els.perPage.value = String(state.perPage);
    els.perPage._cs?.sync();
    filtersPanel?.setState(state.filters);
}

function bindControls() {
    els.search.addEventListener('input', (event) => {
        scheduleUpdate({query: event.target.value.trim()}, 'search');
    });

    els.sort.addEventListener('change', () => update({sort: els.sort.value}));
    els.perPage.addEventListener('change', () => update({perPage: Number(els.perPage.value)}));

    els.viewBtns.forEach((btn) =>
        btn.addEventListener('click', () => update({view: btn.dataset.view}))
    );

    els.tabBtns.forEach((btn) =>
        btn.addEventListener('click', () => update({category: btn.dataset.category}))
    );
    els.categorySelect?.addEventListener('change', () => update({category: els.categorySelect.value}));

    els.pageNumbers.addEventListener('click', (event) => {
        const btn = event.target.closest('[data-page]');
        if (!btn || btn.disabled) return;
        update({page: Number(btn.dataset.page)}, {resetPage: false});
        window.scrollTo({top: 0, behavior: 'smooth'});
    });

    els.gotoInput.addEventListener('change', () => {
        const page = Number.parseInt(els.gotoInput.value, 10);
        if (Number.isFinite(page)) update({page}, {resetPage: false});
        els.gotoInput.value = '';
    });

    els.emptyReset.addEventListener('click', () => {
        els.search.value = '';
        scheduleUpdate({query: ''}, 'filters');
        if (filtersPanel) filtersPanel.reset();
        else scheduleUpdate({filters: emptyFilters()}, 'filters');
        flushPending();
    });
}

async function openByCid(cid) {
    const id = String(cid);
    const cachedCard = state.cards.find((c) => c.cid === id);

    try {
        const card = await loadCard(id);
        if (new URLSearchParams(location.search).get('cid') !== id &&
            !modal.isOpen()) {
            modal.open(card);
        } else if (new URLSearchParams(location.search).get('cid') === id) {
            modal.open(card, {push: false});
        }
    } catch (error) {
        if (cachedCard) {
            console.error('Не удалось загрузить карточку с сервера:', error);
            modal.open(cachedCard);
            return;
        }

        // Карточки нет ни на текущей странице, ни на сервере: убираем cid из адреса.
        console.error('Карточка не найдена:', error);
        const url = new URL(location.href);
        url.searchParams.delete('cid');
        history.replaceState({}, '', url);
    }
}

function bindModal() {
    document.addEventListener('click', (event) => {
        const target = event.target.closest('[data-cid]');
        if (!target || !target.closest('.gallery')) return;
        if (event.metaKey || event.ctrlKey || event.shiftKey || event.button !== 0) return;
        event.preventDefault();
        openByCid(target.dataset.cid);
    });

    document.addEventListener('keydown', (event) => {
        if (event.key === 'Enter') {
            const row = event.target.closest?.('.card-table__row');
            if (row) openByCid(row.dataset.cid);
        }
        if (event.key === 'Escape') {
            if (modal.isOpen()) modal.close();
            else if (filtersPanel?.isOpen()) filtersPanel.close();
        }
    });

    window.addEventListener('popstate', onPopState);
}

// «Назад»/«Вперёд»: состояние каталога восстанавливается из адресной строки. Если параметры
// запроса не изменились (например, закрытие модального окна), load() запрос не отправляет.
function onPopState() {
    clearTimeout(debounceTimer);
    pendingPatch = null;
    Object.assign(state, parseUrlState(location.search));
    applyStateToControls();
    load('none');
    syncModalWithUrl();
}

function syncModalWithUrl() {
    const cid = new URLSearchParams(location.search).get('cid');
    if (!cid) {
        modal.close({updateUrl: false});
        return;
    }
    // Карточка может быть не на текущей странице каталога: openByCid загрузит её с сервера.
    openByCid(cid);
}

function showError(error, retry = start) {
    console.error(error);
    els.status.hidden = false;
    els.status.innerHTML =
        'Failed to load cards. <button type="button" class="gallery__retry">Try again</button>';
    $('.gallery__retry', els.status).addEventListener('click', retry);
}

async function start() {
    let initialState = null;
    try {
        const initialElement = $('#catalog-initial-state');
        if (initialElement?.textContent?.trim()) {
            initialState = JSON.parse(initialElement.textContent);
        }
    } catch (error) {
        console.error('Не удалось прочитать начальное состояние каталога:', error);
    }

    // При SSR фасеты уже пришли вместе с HTML: не делаем повторный запрос.
    if (initialState?.available && initialState.facets) {
        facets = initialState.facets;
    } else {
        els.status.hidden = false;
        els.status.textContent = 'Loading cards…';
        try {
            facets = await loadFacets();
        } catch (error) {
            showError(error, start);
            return;
        }
    }

    if (!filtersPanel) {
        filtersPanel = createFiltersPanel({
            root: els.drawer,
            openButton: els.filtersBtn,
            facets,
            onChange: (filters) => scheduleUpdate({filters}, 'filters'),
        });
    }

    const initialData = initialState?.available && initialState.search
        ? normalizeSearchPayload(initialState.search)
        : null;

    // При SSR состояние фильтров и сортировки приходит в безопасном JSON вместе с данными.
    // При недоступной БД или старом HTML используем адресную строку как резервный источник.
    if (initialData && initialState.state) {
        Object.assign(state, {
            query: initialState.state.query ?? '',
            category: initialState.state.category ?? 'leaders',
            sort: initialState.state.sort ?? 'number-asc',
            page: initialData.page,
            perPage: initialData.pageSize,
            filters: initialState.state.filters ?? emptyFilters(),
        });
    } else {
        Object.assign(state, parseUrlState(location.search));
    }
    applyStateToControls();

    if (initialData) {
        // Сервер уже отрисовал эти карточки. Гидратируем JS-состояние, не заменяя HTML
        // и не отправляя повторные запросы /cards/search и /cards/facets.
        paint(initialData, {preserveSsrCards: true});
        appliedKey = buildApiParams(state).toString();
        commitUrl('init');
    } else {
        appliedKey = null;
        await load('init');
    }

    syncModalWithUrl();
}

initChrome();
enhanceSelect(els.sort, {variant: 'sort'});
enhanceSelect(els.perPage, {variant: 'compact'});
if (els.categorySelect) enhanceSelect(els.categorySelect);
bindControls();
bindModal();
start();
