import {esc, joinOrDash} from './icons.js';
import {sanitize} from './sanitize.js';
import {enhanceSelect} from './custom-select.js';
import {categoryOf} from './catalog.js';

const ICON_COPY =
    '<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><rect x="9" y="9" width="11" height="11" rx="2"/><path d="M5 15V6a2 2 0 0 1 2-2h9" stroke-linecap="round"/></svg>';
const ICON_CLOSE =
    '<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke-linecap="round"/></svg>';

const dash = (value) =>
    value === null || value === undefined || value === '' ? '-' : esc(value);

const pad3 = (n) => String(n).padStart(3, '0');

function urlFor(cid) {
    const url = new URL(location.href);
    url.searchParams.set('cid', cid);
    url.hash = '';
    return url;
}

function variantsOf(card) {
    if (card.variants?.length) return card.variants;
    return [{label: 'Standard', set: card.set, image: card.image, backImage: card.backImage}];
}

function numberLabel(card) {
    const number =
        card.number || card.number === 0
            ? `${pad3(card.number)}${card.setTotal ? `/${card.setTotal}` : ''}`
            : null;
    return dash(number);
}

function specsHtml(card) {
    const left = [
        ['Aspect(s)', joinOrDash(card.aspects)],
        ['Arena', dash(card.arena)],
        ['Cost', dash(card.cost)],
        ['Power', dash(card.power)],
        ['HP', dash(card.hp)],
        ['Upgrade Power', dash(card.upgradePower)],
        ['Upgrade HP', dash(card.upgradeHp)],
    ];
    const right = [
        ['Type(s)', joinOrDash(card.types)],
        ['Keyword(s)', joinOrDash(card.keywords)],
        ['Trait(s)', joinOrDash(card.traits)],
        ['Rarity', dash(card.rarity)],
        ['Set', dash(card.set)],
        ['Artist', dash(card.artist)],
        ['Card Number', numberLabel(card)],
    ];
    const column = (items) =>
        `<div class="card-specs__col">${items
            .map(([label, value]) => `<div class="card-specs__item"><dt>${label}</dt><dd>${value}</dd></div>`)
            .join('')}</div>`;
    return `<dl class="card-specs">${column(left)}${column(right)}</dl>`;
}


function infoHtml(card) {
    const twoSided = Boolean(card.backText);
    const block = (label, html) =>
        `<div class="card-text__label">${label}</div><div class="card-text__body">${sanitize(html)}</div>`;
    const parts = [];

    if (card.frontText) {
        parts.push(
            twoSided
                ? block('Front side card text', card.frontText)
                : `<div class="card-text__body">${sanitize(card.frontText)}</div>`
        );
    }

    if (card.backText) {
        parts.push(block('Reverse side card text', card.backText));
    }

    if (card.rulesText) {
        parts.push(block('Rules text', card.rulesText));
    }

    return `<div class="card-text">${parts.join('')}</div><dl class="card-specs">${specsHtml(card)}</dl>`;
}

function rulingsHtml(card) {
    const rows = (card.rulings ?? [])
        .map(
            (r) => `
      <tr>
        <td class="rulings__date">${esc(r.date ?? '')}</td>
        <td class="rulings__text">${r.title ? `<p><b>${esc(r.title)}</b></p>` : ''}${sanitize(r.text)}</td>
      </tr>`
        )
        .join('');
    return `<table class="rulings"><tbody>${rows}</tbody></table>`;
}

function collectionHtml(card, activeIndex) {
    const groups = new Map();
    variantsOf(card).forEach((variant, index) => {
        const set = variant.set ?? card.set ?? '';
        const code = variant.setCode ?? card.setCode ?? '';
        const key = `${set}|${code}`;
        if (!groups.has(key)) groups.set(key, {set, code, items: []});
        groups.get(key).items.push({variant, index});
    });

    const body = [...groups.values()]
        .map(
            (group) => `
      <div class="printings__group">
        <span>${esc(group.set)}</span><span class="printings__code">${esc(group.code)}</span>
      </div>
      ${group.items
                .map(
                    ({variant, index}) =>
                        `<button type="button" class="printings__row${index === activeIndex ? ' is-active' : ''}" data-variant="${index}">${esc(variant.label)}</button>`
                )
                .join('')}`
        )
        .join('');

    return `<div class="printings"><div class="printings__head"><span>Printing</span><span># in collection</span></div>${body}</div>`;
}

export function createCardModal(overlay) {
    let current = null;
    let lastFocus = null;
    let ui = {};

    function currentVariant() {
        return variantsOf(current.card)[current.variant];
    }

    function updateImage() {
        const {card, side} = current;
        const variant = currentVariant();
        const src =
            side === 'back'
                ? variant.backImage ?? card.backImage ?? variant.image ?? card.image
                : variant.image ?? card.image;
        const hasSrc = Boolean(src);
        ui.img.hidden = !hasSrc;
        ui.placeholder.hidden = hasSrc;
        if (!hasSrc) return;
        ui.img.src = src;
        ui.img.alt = `${card.name}${card.subtitle ? ` - ${card.subtitle}` : ''} (${side})`;
        ui.img.onerror = () => {
            ui.img.hidden = true;
            ui.placeholder.hidden = false;
        };
        ui.img.onload = () => {
            ui.img.hidden = false;
            ui.placeholder.hidden = true;
        };

        const isPortrait = side === 'back' || categoryOf(card) === 'other';
        ui.img.classList.toggle('card-modal__image--portrait', isPortrait);

        ui.sideButtons.forEach((b) => {
            const on = b.dataset.side === side;
            b.classList.toggle('is-active', on);
            b.setAttribute('aria-selected', String(on));
        });
    }

    function updatePanel() {
        const {card, tab} = current;
        ui.tabButtons.forEach((b) => {
            const on = b.dataset.tab === tab;
            b.classList.toggle('is-active', on);
            b.setAttribute('aria-selected', String(on));
        });
        ui.panel.innerHTML =
            tab === 'rulings'
                ? rulingsHtml(card)
                : tab === 'collection'
                    ? collectionHtml(card, current.variant)
                    : infoHtml(card);
        ui.panel.scrollTop = 0;
    }

    function build() {
        const {card} = current;
        const variants = variantsOf(card);
        const portrait = categoryOf(card) === 'other';
        const tabs = [
            ['info', 'Card information'],
            ['collection', 'Add to collection'],
            ...(card.rulings?.length ? [['rulings', 'Additional rulings']] : []),
        ];

        overlay.innerHTML = `
      <div class="card-modal" role="dialog" aria-modal="true" aria-labelledby="card-modal-title" tabindex="-1">
        <div class="card-modal__media">
          <div class="card-modal__image-wrap">
            <img class="card-modal__image" alt="">
            <div class="card-modal__image-placeholder" hidden>Изображение недоступно</div>
          </div>
          <div class="segmented" role="tablist" aria-label="Card side">
            <button type="button" role="tab" class="segmented__btn" data-side="front">Front</button>
            <button type="button" role="tab" class="segmented__btn" data-side="back">Back</button>
          </div>
          <div class="card-modal__variant">
            <select id="variant-select" aria-label="Card variant">
              ${variants
            .map(
                (v, i) =>
                    `<option value="${i}" data-note="${esc(v.set ?? card.set ?? '')}">${esc(v.label)}</option>`
            )
            .join('')}
            </select>
          </div>
        </div>
        <div class="card-modal__main">
          <div class="card-modal__head">
            <div class="card-modal__titles">
              <h2 class="card-modal__title" id="card-modal-title">${sanitize(card.titleHtml ?? card.name)}</h2>
              ${card.subtitle ? `<p class="card-modal__subtitle">${esc(card.subtitle)}</p>` : ''}
            </div>
            <button type="button" class="outline-btn" data-action="copy">${ICON_COPY}<span>Copy link</span></button>
            <button type="button" class="outline-btn outline-btn--icon" data-action="close" aria-label="Close">${ICON_CLOSE}</button>
          </div>
          <div class="segmented segmented--tabs" role="tablist" aria-label="Card details">
            ${tabs
            .map(
                ([key, label]) =>
                    `<button type="button" role="tab" class="segmented__btn" data-tab="${key}">${label}</button>`
            )
            .join('')}
          </div>
          <div class="card-modal__panel" role="tabpanel" tabindex="0"></div>
        </div>
      </div>`;

        ui = {
            modal: overlay.querySelector('.card-modal'),
            img: overlay.querySelector('.card-modal__image'),
            placeholder: overlay.querySelector('.card-modal__image-placeholder'),
            panel: overlay.querySelector('.card-modal__panel'),
            sideButtons: overlay.querySelectorAll('[data-side]'),
            tabButtons: overlay.querySelectorAll('[data-tab]'),
            close: overlay.querySelector('[data-action="close"]'),
            copy: overlay.querySelector('[data-action="copy"]'),
            variant: overlay.querySelector('#variant-select'),
        };

        enhanceSelect(ui.variant, {variant: 'modal'});
        ui.variant.addEventListener('change', () => selectVariant(Number(ui.variant.value)));
        updateImage();
        updatePanel();
    }

    function selectVariant(index) {
        current.variant = index;
        ui.variant.value = String(index);
        ui.variant._cs?.sync();
        updateImage();
        if (current.tab === 'collection') updatePanel();
    }

    async function copyLink() {
        const url = urlFor(current.card.cid).href;
        try {
            await navigator.clipboard.writeText(url);
        } catch {
            const area = document.createElement('textarea');
            area.value = url;
            document.body.append(area);
            area.select();
            document.execCommand('copy');
            area.remove();
        }
        const label = ui.copy.querySelector('span');
        label.textContent = 'Copied!';
        setTimeout(() => {
            if (label.isConnected) label.textContent = 'Copy link';
        }, 1500);
    }

    overlay.addEventListener('click', (event) => {
        if (event.target === overlay) return close();
        const side = event.target.closest('[data-side]');
        const tab = event.target.closest('[data-tab]');
        const printing = event.target.closest('[data-variant]');
        const action = event.target.closest('[data-action]');
        if (side) {
            current.side = side.dataset.side;
            updateImage();
        } else if (tab) {
            current.tab = tab.dataset.tab;
            updatePanel();
        } else if (printing) {
            selectVariant(Number(printing.dataset.variant));
        } else if (action?.dataset.action === 'close') {
            close();
        } else if (action?.dataset.action === 'copy') {
            copyLink();
        }
        return undefined;
    });

    overlay.addEventListener('keydown', (event) => {
        if (event.key !== 'Tab' || overlay.hidden) return;
        const focusable = [...overlay.querySelectorAll('button:not([disabled]), [tabindex="0"]')].filter(
            (node) => node.offsetParent !== null
        );
        if (!focusable.length) return;
        const first = focusable[0];
        const last = focusable[focusable.length - 1];
        if (event.shiftKey && document.activeElement === first) {
            event.preventDefault();
            last.focus();
        } else if (!event.shiftKey && document.activeElement === last) {
            event.preventDefault();
            first.focus();
        }
    });

    function open(card, {push = true} = {}) {
        if (overlay.hidden) lastFocus = document.activeElement;
        current = {card, variant: 0, side: 'front', tab: 'info'};
        build();
        overlay.hidden = false;
        document.body.style.overflow = 'hidden';
        if (push) history.pushState({modal: true, cid: card.cid}, '', urlFor(card.cid));
        ui.modal.focus();
    }

    function close({updateUrl = true} = {}) {
        if (overlay.hidden) return;
        overlay.hidden = true;
        overlay.replaceChildren();
        document.body.style.overflow = '';
        current = null;

        if (updateUrl) {
            if (history.state?.modal) {
                history.back();
            } else {
                const url = new URL(location.href);
                url.searchParams.delete('cid');
                history.replaceState({}, '', url);
            }
        }
        lastFocus?.focus?.();
    }

    return {open, close, isOpen: () => !overlay.hidden};
}
