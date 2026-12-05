const CHEVRON =
    '<svg height="20" width="20" viewBox="0 0 20 20" aria-hidden="true" focusable="false"><path d="M4.516 7.548c0.436-0.446 1.043-0.481 1.576 0l3.908 3.747 3.908-3.747c0.533-0.481 1.141-0.446 1.574 0 0.436 0.445 0.408 1.197 0 1.615-0.406 0.418-4.695 4.502-4.695 4.502-0.217 0.223-0.502 0.335-0.787 0.335s-0.57-0.112-0.789-0.335c0 0-4.287-4.084-4.695-4.502s-0.436-1.17 0-1.615z"></path></svg>';

let openInstance = null;

document.addEventListener('pointerdown', (event) => {
    if (openInstance && !openInstance.root.contains(event.target)) openInstance.close();
});

function el(tag, className, text) {
    const node = document.createElement(tag);
    if (className) node.className = className;
    if (text !== undefined) node.textContent = text;
    return node;
}

export function enhanceSelect(select, {variant = ''} = {}) {
    if (select._cs) {
        select._cs.refresh();
        return select._cs;
    }

    const multiple = select.multiple;
    const placeholder = select.dataset.placeholder || '';

    const root = el('div', `cs${variant ? ` cs--${variant}` : ''}${multiple ? ' cs--multi' : ''}`);
    const control = el('button', 'cs__control');
    control.type = 'button';
    control.setAttribute('aria-haspopup', 'listbox');
    control.setAttribute('aria-expanded', 'false');
    if (select.id) control.id = `${select.id}-control`;
    const ariaLabel = select.getAttribute('aria-label');
    if (ariaLabel) control.setAttribute('aria-label', ariaLabel);

    const valueEl = el('span', 'cs__value');
    const chevron = el('span', 'cs__chevron');
    chevron.innerHTML = CHEVRON;
    control.append(valueEl, chevron);

    const menu = el('ul', 'cs__menu');
    menu.setAttribute('role', 'listbox');
    if (multiple) menu.setAttribute('aria-multiselectable', 'true');
    menu.hidden = true;

    root.append(control, menu);
    select.hidden = true;
    select.insertAdjacentElement('afterend', root);

    const label = select.id ? document.querySelector(`label[for="${select.id}"]`) : null;
    if (label && control.id) label.htmlFor = control.id;

    let active = -1;

    function renderValue() {
        valueEl.replaceChildren();
        const selected = [...select.selectedOptions];
        if (multiple) {
            if (!selected.length) {
                valueEl.append(el('span', 'cs__placeholder', placeholder));
            } else {
                selected.forEach((opt) => valueEl.append(el('span', 'cs__chip', opt.textContent)));
            }
            return;
        }
        const opt = selected[0];
        if (!opt) {
            valueEl.append(el('span', 'cs__placeholder', placeholder));
            return;
        }
        valueEl.append(el('span', 'cs__text', opt.textContent));
        if (opt.dataset.note) valueEl.append(el('span', 'cs__note', opt.dataset.note));
    }

    function syncSelected() {
        [...menu.children].forEach((li, i) => {
            li.setAttribute('aria-selected', String(select.options[i].selected));
        });
        renderValue();
    }

    function refresh() {
        menu.replaceChildren(
            ...[...select.options].map((opt, i) => {
                const li = el('li', 'cs__option');
                li.setAttribute('role', 'option');
                li.dataset.index = String(i);
                if (multiple) li.append(el('span', 'cs__check'));
                li.append(el('span', 'cs__label', opt.textContent));
                if (opt.dataset.note) li.append(el('span', 'cs__note', opt.dataset.note));
                return li;
            })
        );
        syncSelected();
        if (!menu.hidden) setActive(active);
    }

    function setActive(index) {
        const items = [...menu.children];
        if (!items.length) return;
        active = (index + items.length) % items.length;
        items.forEach((li, i) => li.classList.toggle('is-active', i === active));
        items[active].scrollIntoView({block: 'nearest'});
    }

    function open() {
        if (!menu.hidden) return;
        if (openInstance && openInstance !== api) openInstance.close();
        menu.hidden = false;
        root.classList.add('is-open');
        control.setAttribute('aria-expanded', 'true');
        openInstance = api;
        setActive(Math.max(select.selectedIndex, 0));
    }

    function close() {
        if (menu.hidden) return;
        menu.hidden = true;
        root.classList.remove('is-open');
        control.setAttribute('aria-expanded', 'false');
        if (openInstance === api) openInstance = null;
    }

    function choose(index) {
        const opt = select.options[index];
        if (!opt) return;
        if (multiple) {
            opt.selected = !opt.selected;
        } else {
            select.selectedIndex = index;
            close();
        }
        syncSelected();
        select.dispatchEvent(new Event('change', {bubbles: true}));
    }

    control.addEventListener('click', () => (menu.hidden ? open() : close()));

    control.addEventListener('keydown', (event) => {
        const isOpen = !menu.hidden;
        switch (event.key) {
            case 'ArrowDown':
                event.preventDefault();
                if (isOpen) setActive(active + 1);
                else open();
                break;
            case 'ArrowUp':
                event.preventDefault();
                if (isOpen) setActive(active - 1);
                else open();
                break;
            case 'Enter':
            case ' ':
                event.preventDefault();
                if (isOpen) choose(active);
                else open();
                break;
            case 'Escape':
                if (isOpen) {
                    event.preventDefault();
                    event.stopPropagation();
                    close();
                }
                break;
            case 'Tab':
                close();
                break;
            default:
        }
    });

    menu.addEventListener('click', (event) => {
        const item = event.target.closest('.cs__option');
        if (item) choose(Number(item.dataset.index));
    });

    menu.addEventListener('mousemove', (event) => {
        const item = event.target.closest('.cs__option');
        if (item) setActive(Number(item.dataset.index));
    });

    const api = {
        root,
        control,
        refresh,
        sync: syncSelected,
        open,
        close,
    };

    select._cs = api;
    refresh();
    return api;
}
