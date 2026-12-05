import {aspectBadge, costHtml, esc, joinOrDash, rarityBadge} from './icons.js';
import {categoryOf} from './catalog.js';

export function renderGrid(listEl, cards) {
    listEl.replaceChildren(
        ...cards.map((card) => {
            const portrait = categoryOf(card) === 'other';
            const alt = card.subtitle ? `${card.name} - ${card.subtitle}` : card.name;
            const li = document.createElement('li');
            li.className = 'gallery__item';
            li.innerHTML = `
        <article class="card">
          <a href="?cid=${esc(card.cid)}" class="card__link" data-cid="${esc(card.cid)}"
             aria-label="View ${esc(card.name)} card details">
            <img src="${esc(card.image)}" alt="${esc(alt)}"
                 class="card__image${portrait ? ' card__image--portrait' : ''}" loading="lazy">
          </a>
        </article>`;
            return li;
        })
    );
}

const COLUMNS = [
    ['title', 'Title'],
    ['set', 'Set'],
    ['aspect', 'Aspect'],
    ['type', 'Type'],
    ['cost', 'Cost'],
    ['trait', 'Trait'],
    ['rarity', 'Rarity'],
    ['number', 'Card No.'],
];

function numberLabel(card) {
    if (!card.number && card.number !== 0) return '-';
    return card.setTotal ? `${card.number}/${card.setTotal}` : String(card.number);
}

export function renderList(wrapEl, cards) {
    const rows = cards
        .map(
            (card) => `
      <tr class="card-table__row" data-cid="${esc(card.cid)}" tabindex="0" role="link"
          aria-label="View ${esc(card.name)} card details">
        <td class="card-table__title">
          <span class="card-table__name">${esc(card.name)}</span>
          ${card.subtitle ? `<span class="card-table__sub">${esc(card.subtitle)}</span>` : ''}
        </td>
        <td>${esc(card.setCode ?? card.set)}</td>
        <td><span class="aspects">${(card.aspects ?? []).map(aspectBadge).join('')}</span></td>
        <td>${joinOrDash(card.types)}</td>
        <td>${costHtml(card.cost)}</td>
        <td>${joinOrDash(card.traits)}</td>
        <td>${rarityBadge(card.rarity)}</td>
        <td class="card-table__num">${esc(numberLabel(card))}</td>
      </tr>`
        )
        .join('');

    const head = COLUMNS.map(
        ([key, label]) => `<th scope="col" class="card-table__th card-table__th--${key}">${label}</th>`
    ).join('');

    wrapEl.innerHTML = `
    <table class="card-table">
      <thead><tr>${head}</tr></thead>
      <tbody>${rows}</tbody>
    </table>`;
}
