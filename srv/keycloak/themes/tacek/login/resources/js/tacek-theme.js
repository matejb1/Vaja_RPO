// Light/dark toggle for the Taček Keycloak theme.
// Order: ?tacek_theme from the app → saved choice → system setting.
(function () {
  // Browser tab icon: the app's paw (same file as ui/public/favicon.svg) instead of Keycloak's
  var scriptSrc = document.currentScript ? document.currentScript.src : '';
  if (scriptSrc) {
    document.querySelectorAll('link[rel~="icon"]').forEach(function (link) {
      link.parentNode.removeChild(link);
    });
    var icon = document.createElement('link');
    icon.rel = 'icon';
    icon.type = 'image/svg+xml';
    icon.href = scriptSrc.replace(/js\/tacek-theme\.js.*$/, 'img/favicon.svg');
    document.head.appendChild(icon);
  }

  var STORAGE_KEY = 'tacek-theme';
  var LABELS = {
    sl: { dark: 'Vklopi temni način', light: 'Vklopi svetli način' },
    en: { dark: 'Switch to dark mode', light: 'Switch to light mode' },
    de: { dark: 'Dunkelmodus einschalten', light: 'Hellmodus einschalten' }
  };
  var SUN_ICON = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="4"/><path d="M3 12h1m8 -9v1m8 8h1m-9 8v1m-6.4 -15.4l.7 .7m12.1 -.7l-.7 .7m0 11.4l.7 .7m-12.1 -.7l-.7 .7"/></svg>';
  var MOON_ICON = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 3a6 6 0 0 0 9 9a9 9 0 1 1 -9 -9z"/></svg>';

  function readSaved() {
    try { return localStorage.getItem(STORAGE_KEY); } catch (e) { return null; }
  }

  function save(value) {
    try { localStorage.setItem(STORAGE_KEY, value); } catch (e) { /* storage blocked */ }
  }

  var fromUrl = new URLSearchParams(window.location.search).get('tacek_theme');
  var theme = (fromUrl === 'light' || fromUrl === 'dark') ? fromUrl : readSaved();

  if (theme !== 'light' && theme !== 'dark') {
    theme = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  }
  if (fromUrl === 'light' || fromUrl === 'dark') {
    save(theme);
  }

  function applyTheme() {
    document.documentElement.classList.toggle('pf-v5-theme-dark', theme === 'dark');
  }

  function currentLabels() {
    var lang = (document.documentElement.lang || 'en').slice(0, 2);
    return LABELS[lang] || LABELS.en;
  }

  function addToggle() {
    if (document.getElementById('tacek-theme-toggle')) {
      return;
    }
    var button = document.createElement('button');
    button.type = 'button';
    button.id = 'tacek-theme-toggle';

    function render() {
      var isDark = theme === 'dark';
      var label = isDark ? currentLabels().light : currentLabels().dark;
      button.innerHTML = isDark ? SUN_ICON : MOON_ICON;
      button.setAttribute('aria-label', label);
      button.title = label;
    }

    button.addEventListener('click', function () {
      theme = theme === 'dark' ? 'light' : 'dark';
      save(theme);
      applyTheme();
      render();
    });

    render();
    document.body.appendChild(button);
  }

  applyTheme();
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', addToggle);
  } else {
    addToggle();
  }
})();