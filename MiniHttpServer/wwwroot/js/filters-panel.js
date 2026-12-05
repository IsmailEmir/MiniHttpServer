import {emptyFilters, FILTER_DEFS, hasActiveFilters, optionsFor} from './catalog.js';
import {enhanceSelect} from './custom-select.js';

const CLOSE_ICON =
    '<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke-linecap="round"/></svg>';

export function createFiltersPanel({root, openButton, facets, onChange}) {
    let state = emptyFilters();
    const fields = new Map();
    const methods = new Map();

    root.innerHTML = `
    <div class="drawer__panel" role="dialog" aria-labelledby="filters-title">
      <header class="drawer__header">
        <h2 class="drawer__title" id="filters-title">Filters</h2>
        <button type="button" class="drawer__close" aria-label="Close filters">${CLOSE_ICON}</button>
      </header>
      <div class="drawer__body"></div>
      <footer class="drawer__footer">
        <button type="button" class="drawer__btn drawer__btn--clear" disabled>Clear Filters</button>
        <button type="button" class="drawer__btn drawer__btn--done">Close</button>
      </footer>
    </div>`;

    const body = root.querySelector('.drawer__body');
    const closeBtn = root.querySelector('.drawer__close');
    const doneBtn = root.querySelector('.drawer__btn--done');
    const clearBtn = root.querySelector('.drawer__btn--clear');

    for (const def of FILTER_DEFS) {
        const row = document.createElement('div');
        row.className = 'drawer__row';

        const field = document.createElement('div');
        field.className = 'drawer__field';
        const select = document.createElement('select');
        select.multiple = true;
        select.id = `filter-${def.key}`;
        select.dataset.placeholder = def.label;
        select.setAttribute('aria-label', def.label);
        optionsFor(def, facets?.[def.key]).forEach((value) => select.add(new Option(value, value)));
        field.append(select);
        row.append(field);
        body.append(row);
        fields.set(def.key, select);

        if (def.method) {
            const wrap = document.createElement('div');
            wrap.className = 'drawer__method';
            wrap.innerHTML = `<label class="drawer__method-label" for="filter-${def.key}-method">Method</label>`;
            const method = document.createElement('select');
            method.id = `filter-${def.key}-method`;
            method.add(new Option('Or', 'or'));
            method.add(new Option('And', 'and'));
            wrap.append(method);
            row.append(wrap);
            methods.set(def.key, method);
            enhanceSelect(method);
            method.addEventListener('change', collect);
        }

        enhanceSelect(select);
        select.addEventListener('change', collect);
    }

    function collect() {
        for (const def of FILTER_DEFS) {
            state[def.key] = {
                values: [...fields.get(def.key).selectedOptions].map((o) => o.value),
                method: methods.get(def.key)?.value ?? 'or',
            };
        }
        clearBtn.disabled = !hasActiveFilters(state);
        onChange(structuredClone(state));
    }

    function reset() {
        for (const select of fields.values()) {
            [...select.options].forEach((o) => (o.selected = false));
            select._cs.sync();
        }
        for (const select of methods.values()) {
            select.selectedIndex = 0;
            select._cs.sync();
        }
        collect();
    }

    // Восстанавливает выбранные фильтры (например, из URL) без вызова onChange.
    function setState(next) {
        for (const def of FILTER_DEFS) {
            const select = fields.get(def.key);
            const wanted = new Set(next?.[def.key]?.values ?? []);

            // Значение из URL, которого нет в списке, всё равно показывается выбранным:
            // сервер вернёт по нему пустой результат, как и для любого несуществующего значения.
            let added = false;
            for (const value of wanted) {
                if (![...select.options].some((o) => o.value === value)) {
                    select.add(new Option(value, value));
                    added = true;
                }
            }

            [...select.options].forEach((o) => (o.selected = wanted.has(o.value)));
            if (added) select._cs.refresh();
            else select._cs.sync();

            const method = methods.get(def.key);
            if (method) {
                method.value = next?.[def.key]?.method === 'and' ? 'and' : 'or';
                method._cs.sync();
            }

            state[def.key] = {
                values: [...select.selectedOptions].map((o) => o.value),
                method: method?.value ?? 'or',
            };
        }
        clearBtn.disabled = !hasActiveFilters(state);
    }

    function open() {
        root.classList.add('is-open');
        root.setAttribute('aria-hidden', 'false');
        openButton?.setAttribute('aria-expanded', 'true');
        closeBtn.focus();
    }

    function close() {
        if (!root.classList.contains('is-open')) return;
        root.classList.remove('is-open');
        root.setAttribute('aria-hidden', 'true');
        openButton?.setAttribute('aria-expanded', 'false');
        openButton?.focus();
    }

    openButton?.addEventListener('click', () => (root.classList.contains('is-open') ? close() : open()));
    closeBtn.addEventListener('click', close);
    doneBtn.addEventListener('click', close);
    clearBtn.addEventListener('click', reset);

    return {
        open,
        close,
        reset,
        setState,
        isOpen: () => root.classList.contains('is-open'),
    };
}
