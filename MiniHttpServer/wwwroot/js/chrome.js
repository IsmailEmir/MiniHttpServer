export function initChrome() {
    const header = document.querySelector('.header');
    if (header) {
        const onScroll = () => header.classList.toggle('header--scrolled', window.scrollY >= 1);
        window.addEventListener('scroll', onScroll, {passive: true});
        onScroll();
    }

    const menuBtn = document.querySelector('.header__menu');
    const navLists = [
        document.querySelector('.header__nav-list-left'),
        document.querySelector('.header__nav-list-right'),
    ].filter(Boolean);

    if (menuBtn && navLists.length) {
        let isOpen = false;
        menuBtn.addEventListener('click', () => {
            isOpen = !isOpen;
            menuBtn.setAttribute('aria-expanded', String(isOpen));
            navLists.forEach((list) => {
                list.style.display = isOpen ? 'flex' : 'none';
            });
        });
    }

    document.querySelectorAll('a[href^="#"]').forEach((link) => {
        link.addEventListener('click', (event) => {
            const href = link.getAttribute('href');
            if (href === '#' || href === '#!') return;
            const target = document.querySelector(href);
            if (target) {
                event.preventDefault();
                target.scrollIntoView({behavior: 'smooth', block: 'start'});
            }
        });
    });
}
