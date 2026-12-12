const THEME_STORAGE_KEY = 'theme';

const THEME_REVEAL_DURATION_MS = 600;

function setUpThemeToggle() {
  const root = document.documentElement;
  for (const button of document.querySelectorAll('[data-theme-toggle]')) {
    button.addEventListener('click', () => {
      const next = root.dataset.theme === 'light' ? 'dark' : 'light';
      const applyTheme = () => {
        root.dataset.theme = next;
        localStorage.setItem(THEME_STORAGE_KEY, next);
      };

      const canAnimate = document.startViewTransition && !matchMedia('(prefers-reduced-motion: reduce)').matches;
      if (canAnimate) {
        revealThemeFrom(button, applyTheme);
      } else {
        applyTheme();
      }
    });
  }
}

function revealThemeFrom(origin, applyTheme) {
  const rect = origin.getBoundingClientRect();
  const x = rect.left + rect.width / 2;
  const y = rect.top + rect.height / 2;
  const endRadius = Math.hypot(Math.max(x, innerWidth - x), Math.max(y, innerHeight - y));

  const transition = document.startViewTransition(applyTheme);
  transition.ready.then(() => {
    document.documentElement.animate(
      { clipPath: [`circle(0px at ${x}px ${y}px)`, `circle(${endRadius}px at ${x}px ${y}px)`] },
      { duration: THEME_REVEAL_DURATION_MS, easing: 'ease-in-out', pseudoElement: '::view-transition-new(root)' },
    );
  });
}

function setUpTypewriter() {
  const element = document.querySelector('[data-typewriter]');
  if (!element || matchMedia('(prefers-reduced-motion: reduce)').matches) return;

  const titles = JSON.parse(element.dataset.typewriter);
  if (titles.length === 0) return;

  const TYPE_DELAY_MS = 150;
  const DELETE_DELAY_MS = 60;
  const HOLD_DELAY_MS = 1500;

  let titleIndex = 0;
  let length = titles[0].length;
  let deleting = true;

  const tick = () => {
    const title = titles[titleIndex];
    length += deleting ? -1 : 1;
    element.textContent = title.slice(0, length);

    let delay = deleting ? DELETE_DELAY_MS : TYPE_DELAY_MS;
    if (!deleting && length === title.length) {
      deleting = true;
      delay = HOLD_DELAY_MS;
    } else if (deleting && length === 0) {
      deleting = false;
      titleIndex = (titleIndex + 1) % titles.length;
    }
    setTimeout(tick, delay);
  };

  setTimeout(tick, HOLD_DELAY_MS);
}

function setUpActiveSectionHighlight() {
  const links = document.querySelectorAll('[data-nav-link]');
  const sections = document.querySelectorAll('main > section[id]');
  if (sections.length === 0) return;

  const setActive = (id) => {
    for (const link of links) link.classList.toggle('is-active', link.dataset.navLink === id);
  };

  const observer = new IntersectionObserver(
    (entries) => {
      for (const entry of entries) {
        if (entry.isIntersecting) setActive(entry.target.id);
      }
    },
    { rootMargin: '-25% 0px -70% 0px' },
  );
  sections.forEach((section) => observer.observe(section));

  addEventListener('scroll', () => {
    if (innerHeight + scrollY >= document.body.scrollHeight - 10) {
      setActive(sections[sections.length - 1].id);
    }
  }, { passive: true });

  setActive(sections[0].id);
}

function setUpMobileMenu() {
  const menu = document.getElementById('mobile-menu');
  const openButton = document.querySelector('[data-menu-open]');
  if (!menu || !openButton) return;

  const setOpen = (open) => {
    menu.hidden = !open;
    openButton.setAttribute('aria-expanded', String(open));
    if (open) menu.querySelector('[data-menu-close]').focus();
  };

  openButton.addEventListener('click', () => setOpen(true));
  for (const closer of menu.querySelectorAll('[data-menu-close]')) {
    closer.addEventListener('click', () => setOpen(false));
  }
  menu.addEventListener('click', (event) => {
    if (event.target === menu) setOpen(false);
  });
  addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !menu.hidden) setOpen(false);
  });
}

function setUpScrollReveal() {
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) return;

  const observer = new IntersectionObserver(
    (entries) => {
      for (const entry of entries) {
        if (!entry.isIntersecting) continue;
        entry.target.classList.add('is-visible');
        observer.unobserve(entry.target);
      }
    },
    { rootMargin: '0px 0px -10% 0px' },
  );

  for (const section of document.querySelectorAll('main > section:not(.hero)')) {
    section.classList.add('reveal');
    observer.observe(section);
  }
}

setUpThemeToggle();
setUpTypewriter();
setUpScrollReveal();
setUpActiveSectionHighlight();
setUpMobileMenu();
