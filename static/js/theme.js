const THEMES = ['corporate', 'dark', 'light', 'luxury'];
const DEFAULT_THEME = 'corporate';

function getCurrentTheme() {
    return document.documentElement.getAttribute('data-theme') || DEFAULT_THEME;
}

function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('theme', theme);
    updateThemeTitle();
}

function initTheme() {
    const saved = localStorage.getItem('theme');
    if (saved) {
        applyTheme(saved);
    }
    
    /* if (saved && THEMES.includes(saved)) {
        applyTheme(saved);
    }
    updateThemeIcon();
    updateThemeTitle(); */
}

function nextTheme() {
    const current = getCurrentTheme();
    let idx = THEMES.indexOf(current);
    if (idx === -1) idx = 0;
    applyTheme(THEMES[(idx + 1) % THEMES.length]);
    updateThemeIcon();
    updateThemeTitle();
}

function updateThemeIcon() {
    const theme = getCurrentTheme();
    const sun = document.querySelector('.theme-toggle .icon-sun');
    const moon = document.querySelector('.theme-toggle .icon-moon');
    if (!sun || !moon) return;

    const isDark = theme === 'dark' || theme === 'luxury';
    moon.style.display = isDark ? 'none' : 'inline';
    sun.style.display = isDark ? 'inline' : 'none';
}

const THEME_LABELS = {
    corporate: 'Corporate',
    dark: 'Dark',
    light: 'Light',
    luxury: 'Luxury',
};

function updateThemeTitle() {
    const btn = document.querySelector('.theme-toggle');
    if (!btn) return;
    const theme = getCurrentTheme();
    btn.title = `Тема: ${THEME_LABELS[theme] || theme}`;
}

document.addEventListener('DOMContentLoaded', initTheme);