const ALLOWED_TAGS = new Set(['B', 'STRONG', 'I', 'EM', 'BR', 'P', 'SPAN', 'UL', 'OL', 'LI']);
const DROP_WITH_CONTENT = new Set(['SCRIPT', 'STYLE', 'IFRAME', 'OBJECT', 'EMBED']);
const ICON_CLASS = /^icon(?:[\w-]*)(?: icon[\w-]*)*$/;

function clean(node) {
    for (const child of [...node.childNodes]) {
        if (child.nodeType === Node.TEXT_NODE) continue;

        if (child.nodeType !== Node.ELEMENT_NODE) {
            child.remove();
            continue;
        }

        if (DROP_WITH_CONTENT.has(child.tagName)) {
            child.remove();
            continue;
        }

        clean(child);

        if (!ALLOWED_TAGS.has(child.tagName)) {
            child.replaceWith(...child.childNodes);
            continue;
        }

        const cls = child.tagName === 'SPAN' ? child.getAttribute('class') : null;
        for (const attr of [...child.attributes]) child.removeAttribute(attr.name);
        if (cls && ICON_CLASS.test(cls.trim())) child.setAttribute('class', cls.trim());
    }
}

export function sanitize(html) {
    const template = document.createElement('template');
    template.innerHTML = html ?? '';
    clean(template.content);
    return template.innerHTML;
}
