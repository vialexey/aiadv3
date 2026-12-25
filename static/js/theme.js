const THEMES = ["corporate", "dark", "cmyk", "dracula", "lemonade", "halloween", "garden",];
const DEFAULT_THEME = 'corporate';

document.addEventListener('DOMContentLoaded', initTheme);

function initTheme() {
    const saved = localStorage.getItem('theme');
    if (saved) {
        //console.log(`theme saved: ${saved}`)
        applyTheme(saved);
    } else {
        //console.log(`no theme saved`)
        applyTheme(DEFAULT_THEME);
    }
}

function applyTheme(theme) {
    //console.log(`apply theme: ${theme}`)
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('theme', theme);
}
