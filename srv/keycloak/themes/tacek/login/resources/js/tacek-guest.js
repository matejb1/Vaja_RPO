// Login and registration page: "Continue without signing in" link back to the app's home page.
(function () {
  'use strict';

  var APP_URL_FALLBACK = 'http://localhost:4200';
  var APP_URL_KEY = 'tacek-app-url';
  var THEME_KEY = 'tacek-theme';
  var SUPPORTED_LANGUAGES = ['sl', 'en', 'de'];

  var LABELS = {
    login: { sl: 'Nadaljuj brez prijave', en: 'Continue without signing in', de: 'Ohne Anmeldung fortfahren' },
    register: { sl: 'Nadaljuj brez registracije', en: 'Continue without registering', de: 'Ohne Registrierung fortfahren' }
  };

  var ARROW_ICON = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" ' +
    'stroke-linejoin="round" aria-hidden="true"><path d="M5 12l14 0"/><path d="M13 18l6 -6"/><path d="M13 6l6 6"/></svg>';

  function readStorage(key) {
    try { return localStorage.getItem(key); } catch (e) { return null; }
  }

  function writeStorage(key, value) {
    try { localStorage.setItem(key, value); } catch (e) { /* storage blocked */ }
  }

  // The login URL contains the app's redirect_uri, the registration URL does not: remember it
  // Keycloak's own pages (profile, password change) also log in here with a redirect_uri back
  // to Keycloak – that is not the app, so Keycloak's origin is never used or remembered.
  function isAppOrigin(origin) {
    return !!origin && origin !== window.location.origin;
  }

  function readAppUrl() {
    var redirectUri = new URLSearchParams(window.location.search).get('redirect_uri');
    if (redirectUri) {
      try {
        var origin = new URL(redirectUri).origin;
        if (isAppOrigin(origin)) {
          writeStorage(APP_URL_KEY, origin);
          return origin;
        }
      } catch (e) { /* invalid redirect_uri */ }
    }
    var saved = readStorage(APP_URL_KEY);
    return isAppOrigin(saved) ? saved : APP_URL_FALLBACK;
  }

  // Home page of the app with the same theme and language as this page
  function homeUrl(lang) {
    var target = new URL('/', readAppUrl());
    var theme = document.documentElement.classList.contains('pf-v5-theme-dark') ? 'dark' : 'light';
    target.searchParams.set('tacek_theme', readStorage(THEME_KEY) || theme);
    if (SUPPORTED_LANGUAGES.indexOf(lang) !== -1) {
      target.searchParams.set('tacek_lang', lang);
    }
    return target.toString();
  }

  function addGuestLink() {
    var page = document.getElementById('kc-register-form') ? 'register'
      : document.getElementById('kc-form-login') ? 'login'
      : null;
    var card = document.querySelector('.pf-v5-c-login__main');
    if (!page || !card || document.getElementById('tacek-guest')) {
      return;
    }

    var lang = (document.documentElement.lang || 'en').slice(0, 2);
    var label = LABELS[page][lang] || LABELS[page].en;

    var wrapper = document.createElement('div');
    wrapper.id = 'tacek-guest';
    wrapper.className = 'tacek-guest';

    var link = document.createElement('a');
    link.className = 'tacek-guest-link';
    link.href = homeUrl(lang);
    link.innerHTML = ARROW_ICON;
    link.insertBefore(document.createTextNode(label), link.firstChild);

    wrapper.appendChild(link);
    // Login page: directly under "New user? Register", otherwise at the bottom of the card
    var place = document.getElementById('kc-registration-container') || card;
    place.appendChild(wrapper);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', addGuestLink);
  } else {
    addGuestLink();
  }
})();
