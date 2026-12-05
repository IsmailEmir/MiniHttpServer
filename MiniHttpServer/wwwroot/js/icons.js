export const esc = (value) =>
    String(value ?? '').replace(/[&<>"']/g, (ch) => ({
        '&': '&amp;',
        '<': '&lt;',
        '>': '&gt;',
        '"': '&quot;',
        "'": '&#39;',
    }[ch]));

export const slug = (value) =>
    String(value ?? '')
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, '-')
        .replace(/^-|-$/g, '');

export function aspectBadge(name) {
    return `<span class="aspect aspect--${slug(name)}" role="img" aria-label="${esc(name)}" title="${esc(name)}"></span>`;
}

export function costHtml(cost) {
    if (cost === null || cost === undefined || cost === '') return '-';
    return `<span class="cost">${esc(cost)}<svg class="cost__icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2l8.66 5v10L12 22l-8.66-5V7z"/></svg></span>`;
}

export function rarityBadge(rarity) {
    if (!rarity) return '-';
    return `<span class="rarity rarity--${slug(rarity)}" role="img" aria-label="${esc(rarity)}" title="${esc(rarity)}"></span>`;
}

export const joinOrDash = (list) => {
    const items = (list ?? []).filter((v) => v !== null && v !== undefined && v !== '');
    return items.length ? items.map(esc).join(', ') : '-';
};
