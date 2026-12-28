// Taček header for the Keycloak account console.
// Same markup, sizes, icons and behaviour as ui/src/app/shared/layout/header.
(function () {
  'use strict';

  var APP_URL_FALLBACK = 'http://localhost:4200';
  var THEME_KEY = 'tacek-theme';
  var LOCALE_KEY = 'tacek-locale';
  var APP_URL_KEY = 'tacek-app-url';
  var DARK_CLASS = 'pf-v5-theme-dark';
  var NOTICE_TIME_MS = 5000;
  var ACCOUNT_URL_PATTERN = /\/realms\/[^/]+\/account\/?(\?|$)/;
  var SCRIPT_SRC = document.currentScript ? document.currentScript.src : '';

  // Translations come from the theme's messages_*.properties (keys "tacek.*"),
  // served by Keycloak at /resources/{realm}/account/{locale}
  var TEXTS = { sl: {}, en: {}, de: {} };
  var TEXT_PREFIX = 'tacek.';

  function loadTexts(environment, code) {
    var url = environment.serverBaseUrl + '/resources/' + environment.realm + '/account/' + code;
    return fetch(url)
      .then(function (response) { return response.json(); })
      .then(function (messages) {
        messages.forEach(function (message) {
          if (message.key.indexOf(TEXT_PREFIX) === 0) {
            TEXTS[code][message.key.slice(TEXT_PREFIX.length)] = message.value;
          }
        });
      })
      .catch(function () { /* no translations: texts stay empty */ });
  }

  var LANGUAGES = [
    { code: 'sl', label: 'Slovenščina', flag: 'si' },
    { code: 'en', label: 'English', flag: 'gb' },
    { code: 'de', label: 'Deutsch', flag: 'de' }
  ];

  // Tabler outline icons (same as the app's ti-* icons)
  var ICONS = {
    'menu-2': '<path d="M4 6l16 0"/><path d="M4 12l16 0"/><path d="M4 18l16 0"/>',
    x: '<path d="M18 6l-12 12"/><path d="M6 6l12 12"/>',
    paw: '<path d="M14.7 13.5c-1.1 -2 -1.441 -2.5 -2.7 -2.5c-1.259 0 -1.736 .755 -2.836 2.747c-.942 1.703 -2.846 1.845 -3.321 3.291c-.097 .265 -.145 .677 -.143 .962c0 1.176 .787 2 1.8 2c1.259 0 3 -1 4.5 -1s3.241 1 4.5 1c1.013 0 1.8 -.823 1.8 -2c0 -.285 -.049 -.697 -.146 -.962c-.475 -1.451 -2.512 -1.835 -3.454 -3.538"/>' +
         '<path d="M20.188 8.082a1.039 1.039 0 0 0 -.406 -.082h-.015c-.735 .012 -1.56 .75 -1.993 1.866c-.519 1.335 -.28 2.7 .538 3.052c.129 .055 .267 .082 .406 .082c.739 0 1.575 -.742 2.011 -1.866c.516 -1.335 .273 -2.7 -.54 -3.052l-.001 0"/>' +
         '<path d="M9.474 9c.055 0 .109 0 .163 -.011c.944 -.128 1.533 -1.346 1.32 -2.722c-.203 -1.297 -1.047 -2.267 -1.932 -2.267c-.055 0 -.109 0 -.163 .011c-.944 .128 -1.533 1.346 -1.32 2.722c.204 1.293 1.048 2.267 1.933 2.267"/>' +
         '<path d="M16.456 6.733c.214 -1.376 -.375 -2.594 -1.32 -2.722a1.164 1.164 0 0 0 -.162 -.011c-.885 0 -1.728 .97 -1.93 2.267c-.214 1.376 .375 2.594 1.32 2.722c.054 .007 .108 .011 .162 .011c.885 0 1.73 -.974 1.93 -2.267"/>' +
         '<path d="M5.69 12.918c.816 -.352 1.054 -1.719 .536 -3.052c-.436 -1.124 -1.271 -1.866 -2.009 -1.866c-.14 0 -.277 .027 -.407 .082c-.816 .352 -1.054 1.719 -.536 3.052c.436 1.124 1.271 1.866 2.009 1.866c.14 0 .277 -.027 .407 -.082"/>',
    home: '<path d="M5 12l-2 0l9 -9l9 9l-2 0"/><path d="M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7"/><path d="M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6"/>',
    'shopping-bag': '<path d="M6.331 8h11.339a2 2 0 0 1 1.977 2.304l-1.255 8.152a3 3 0 0 1 -2.966 2.544h-6.852a3 3 0 0 1 -2.965 -2.544l-1.255 -8.152a2 2 0 0 1 1.977 -2.304"/><path d="M9 11v-5a3 3 0 0 1 6 0v5"/>',
    'building-store': '<path d="M3 21l18 0"/><path d="M3 7v1a3 3 0 0 0 6 0v-1m0 1a3 3 0 0 0 6 0v-1m0 1a3 3 0 0 0 6 0v-1h-18l2 -4h14l2 4"/><path d="M5 21l0 -10.15"/><path d="M19 21l0 -10.15"/><path d="M9 21v-4a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v4"/>',
    package: '<path d="M12 3l8 4.5l0 9l-8 4.5l-8 -4.5l0 -9l8 -4.5"/><path d="M12 12l8 -4.5"/><path d="M12 12l0 9"/><path d="M12 12l-8 -4.5"/><path d="M16 5.25l-8 4.5"/>',
    user: '<path d="M8 7a4 4 0 1 0 8 0a4 4 0 0 0 -8 0"/><path d="M6 21v-2a4 4 0 0 1 4 -4h4a4 4 0 0 1 4 4v2"/>',
    settings: '<path d="M10.325 4.317c.426 -1.756 2.924 -1.756 3.35 0a1.724 1.724 0 0 0 2.573 1.066c1.543 -.94 3.31 .826 2.37 2.37a1.724 1.724 0 0 0 1.065 2.572c1.756 .426 1.756 2.924 0 3.35a1.724 1.724 0 0 0 -1.066 2.573c.94 1.543 -.826 3.31 -2.37 2.37a1.724 1.724 0 0 0 -2.572 1.065c-.426 1.756 -2.924 1.756 -3.35 0a1.724 1.724 0 0 0 -2.573 -1.066c-1.543 .94 -3.31 -.826 -2.37 -2.37a1.724 1.724 0 0 0 -1.065 -2.572c-1.756 -.426 -1.756 -2.924 0 -3.35a1.724 1.724 0 0 0 1.066 -2.573c-.94 -1.543 .826 -3.31 2.37 -2.37c1 .608 2.296 .07 2.572 -1.065"/><path d="M9 12a3 3 0 1 0 6 0a3 3 0 0 0 -6 0"/>',
    'id-badge': '<path d="M5 6a3 3 0 0 1 3 -3h8a3 3 0 0 1 3 3v12a3 3 0 0 1 -3 3h-8a3 3 0 0 1 -3 -3l0 -12"/><path d="M10 13a2 2 0 1 0 4 0a2 2 0 1 0 -4 0"/><path d="M10 6h4"/><path d="M9 18h6"/>',
    lock: '<path d="M5 13a2 2 0 0 1 2 -2h10a2 2 0 0 1 2 2v6a2 2 0 0 1 -2 2h-10a2 2 0 0 1 -2 -2v-6"/><path d="M11 16a1 1 0 1 0 2 0a1 1 0 0 0 -2 0"/><path d="M8 11v-4a4 4 0 1 1 8 0v4"/>',
    logout: '<path d="M14 8v-2a2 2 0 0 0 -2 -2h-7a2 2 0 0 0 -2 2v12a2 2 0 0 0 2 2h7a2 2 0 0 0 2 -2v-2"/><path d="M9 12h12l-3 -3"/><path d="M18 15l3 -3"/>',
    sun: '<path d="M8 12a4 4 0 1 0 8 0a4 4 0 1 0 -8 0"/><path d="M3 12h1m8 -9v1m8 8h1m-9 8v1m-6.4 -15.4l.7 .7m12.1 -.7l-.7 .7m0 11.4l.7 .7m-12.1 -.7l-.7 .7"/>',
    moon: '<path d="M12 3c.132 0 .263 0 .393 0a7.5 7.5 0 0 0 7.92 12.446a9 9 0 1 1 -8.313 -12.454l0 .008"/>',
    check: '<path d="M5 12l5 5l10 -10"/>',
    'circle-check': '<path d="M3 12a9 9 0 1 0 18 0a9 9 0 1 0 -18 0"/><path d="M9 12l2 2l4 -4"/>'
  };

  function icon(name, sizeClass) {
    return '<span class="th-i' + (sizeClass ? ' ' + sizeClass : '') + '">' +
      '<svg class="th-svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" ' +
      'stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' + ICONS[name] + '</svg></span>';
  }

  // Translated text: filled in by applyTexts()
  function text(key) {
    return '<span data-t="' + key + '"></span>';
  }

  function escapeHtml(value) {
    return String(value).replace(/[&<>"']/g, function (character) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[character];
    });
  }

  function removeElement(element) {
    if (element && element.parentNode) {
      element.parentNode.removeChild(element);
    }
  }

  function readStorage(key) {
    try { return localStorage.getItem(key); } catch (e) { return null; }
  }

  function writeStorage(key, value) {
    try { localStorage.setItem(key, value); } catch (e) { /* storage blocked */ }
  }

  function isSupportedLocale(code) {
    return typeof code === 'string' && Object.prototype.hasOwnProperty.call(TEXTS, code);
  }

  // ===== one-time parameters from the app =====
  var pageUrl = new URL(window.location.href);
  var themeFromUrl = pageUrl.searchParams.get('tacek_theme');
  var localeFromUrl = (pageUrl.searchParams.get('kc_locale') || '').slice(0, 2);
  // "Change password" from our header: open Keycloak's password form (same one the app uses)
  // The console may first bounce through Keycloak's login (the URL comes back without our
  // parameter), so the request is also kept in sessionStorage for a few seconds.
  var PASSWORD_KEY = 'tacek-pending-password';
  var PASSWORD_WINDOW_MS = 15000;
  if (pageUrl.searchParams.get('tacek_action') === 'password') {
    try { sessionStorage.setItem(PASSWORD_KEY, String(Date.now())); } catch (e) { /* storage blocked */ }
  }
  // After the password form Keycloak returns with ?kc_action=UPDATE_PASSWORD&kc_action_status=success
  // (the console uses response_mode=query; check the hash too, just in case)
  var actionParams = new URLSearchParams(window.location.search + '&' + window.location.hash.replace(/^#/, ''));
  var passwordChangedNotice = actionParams.get('kc_action_status') === 'success' &&
    (actionParams.get('kc_action') || 'UPDATE_PASSWORD').toUpperCase() === 'UPDATE_PASSWORD';

  var pendingPasswordChange = (function () {
    try {
      var since = Number(sessionStorage.getItem(PASSWORD_KEY));
      return since > 0 && Date.now() - since < PASSWORD_WINDOW_MS;
    } catch (e) {
      return pageUrl.searchParams.get('tacek_action') === 'password';
    }
  })();

  if (pageUrl.searchParams.has('tacek_theme') || pageUrl.searchParams.has('kc_locale') ||
      pageUrl.searchParams.has('tacek_action')) {
    pageUrl.searchParams.delete('tacek_theme');
    pageUrl.searchParams.delete('kc_locale');
    pageUrl.searchParams.delete('tacek_action');
    window.history.replaceState(window.history.state, '', pageUrl.toString());
  }
  if (pendingPasswordChange) {
    // hide the "Signing in" list while we jump to the password form
    document.documentElement.classList.add('tacek-redirecting');
  }

  // ===== theme: ?tacek_theme from the app → saved choice → system setting =====
  var theme = (themeFromUrl === 'light' || themeFromUrl === 'dark') ? themeFromUrl : readStorage(THEME_KEY);

  if (theme !== 'light' && theme !== 'dark') {
    theme = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  }
  if (themeFromUrl === theme) {
    writeStorage(THEME_KEY, theme);
  }

  function applyTheme() {
    document.documentElement.classList.toggle(DARK_CLASS, theme === 'dark');
  }

  applyTheme();

  // ===== user data: read the account console's own request for the user =====
  var accountUser = null;
  var onAccountUser = null;
  var onLocaleSaved = null;

  // Locale from a saved user: attributes.locale (array or text) or locale
  function readSavedLocale(user) {
    var attributes = user.attributes || {};
    var value = attributes.locale || user.locale;
    if (Array.isArray(value)) {
      value = value[0];
    }
    return value ? String(value).slice(0, 2) : null;
  }

  function requestUrl(input) {
    if (typeof input === 'string') {
      return input;
    }
    return input && input.url ? input.url : String(input);
  }

  function setAccountUser(user) {
    if (user && (user.firstName || user.username)) {
      accountUser = user;
      if (onAccountUser) {
        onAccountUser();
      }
    }
  }

  // Authorization header of a request (plain object, Headers or array of pairs)
  function readAuthorization(input, options) {
    var headers = (options && options.headers) || (input && input.headers);
    if (!headers) {
      return null;
    }
    if (typeof headers.get === 'function') {
      return headers.get('Authorization');
    }
    if (Array.isArray(headers)) {
      for (var i = 0; i < headers.length; i++) {
        if (String(headers[i][0]).toLowerCase() === 'authorization') {
          return headers[i][1];
        }
      }
      return null;
    }
    return headers.Authorization || headers.authorization || null;
  }

  (function watchAccountRequests() {
    var originalFetch = window.fetch;
    if (typeof originalFetch !== 'function') {
      return;
    }
    // any request of the account console: <...>/realms/<realm>/account[/...]
    var ANY_ACCOUNT_REQUEST = /^(.*\/realms\/[^/]+\/account)(\/|\?|$)/;
    var userRequested = false;

    // Pages like "Signing in" do not load the user: load it once with the console's own token
    function loadAccountUser(accountBaseUrl, authorization) {
      if (accountUser || userRequested) {
        return;
      }
      userRequested = true;
      originalFetch.call(window, accountBaseUrl, {
        headers: { Authorization: authorization, Accept: 'application/json' }
      }).then(function (response) {
        return response.ok ? response.json() : null;
      }).then(setAccountUser).catch(function () {
        userRequested = false;
      });
    }

    window.fetch = function (input, options) {
      var result = originalFetch.apply(this, arguments);
      var url = requestUrl(input);

      var accountMatch = ANY_ACCOUNT_REQUEST.exec(url);
      if (accountMatch && !accountUser) {
        var authorization = readAuthorization(input, options);
        if (authorization) {
          loadAccountUser(accountMatch[1], authorization);
        }
      }

      // GET /realms/<realm>/account (with or without ?userProfileMetadata=true) returns the user
      if (ACCOUNT_URL_PATTERN.test(url)) {
        var method = String((options && options.method) || (input && input.method) || 'GET').toUpperCase();

        // Personal info saved: take the new name and language from the sent data
        if ((method === 'POST' || method === 'PUT') && options && typeof options.body === 'string') {
          var savedUser = null;
          try { savedUser = JSON.parse(options.body); } catch (e) { /* not JSON */ }
          result.then(function (response) {
            if (!response.ok || !savedUser) {
              return;
            }
            setAccountUser(Object.assign({}, accountUser || {}, savedUser));
            var savedLocale = readSavedLocale(savedUser);
            if (savedLocale && onLocaleSaved) {
              onLocaleSaved(savedLocale);
            }
          }).catch(function () { /* request failed */ });
        }

        result.then(function (response) {
          if (!response.ok || method !== 'GET') {
            return;
          }
          response.clone().json().then(setAccountUser).catch(function () { /* not JSON */ });
        }).catch(function () { /* request failed */ });
      }
      return result;
    };
  })();

  // ===== data from Keycloak =====
  // Keycloak's account console (keycloak.v3, index.ftl) puts its settings into
  // <script id="environment" type="application/json">. Keycloak's own React app
  // reads it the same way (keycloak-ui-shared, getInjectedEnvironment).
  function readEnvironment() {
    var element = document.getElementById('environment');
    if (!element) {
      return {};
    }
    try { return JSON.parse(element.textContent || '{}'); } catch (e) { return {}; }
  }

  // "Home" / "All products" must lead to the app, never back to Keycloak itself
  // (Keycloak's own login round-trips used to store Keycloak's origin as the "app").
  function isAppOrigin(origin, environment) {
    if (!origin) {
      return false;
    }
    var keycloakOrigin = window.location.origin;
    try {
      keycloakOrigin = new URL(environment.serverBaseUrl || window.location.href).origin;
    } catch (e) { /* keep location origin */ }
    return origin !== keycloakOrigin && origin !== window.location.origin;
  }

  function readAppUrl(environment) {
    if (environment.referrerUrl) {
      try {
        var origin = new URL(environment.referrerUrl).origin;
        if (isAppOrigin(origin, environment)) {
          writeStorage(APP_URL_KEY, origin);
          return origin;
        }
      } catch (e) { /* invalid referrer */ }
    }
    var saved = readStorage(APP_URL_KEY);
    return isAppOrigin(saved, environment) ? saved : APP_URL_FALLBACK;
  }

  function readResourceUrl(environment) {
    if (SCRIPT_SRC) {
      return SCRIPT_SRC.replace(/js\/tacek-header\.js.*$/, '');
    }
    return (environment.resourceUrl || '').replace(/\/?$/, '/');
  }

  // Given name like in the app (given_name, else username). Taken from the user data that the
  // account console loads (/realms/<realm>/account), never from translated page text.
  function readGivenName() {
    return accountUser ? (accountUser.firstName || accountUser.username || '') : '';
  }

  // ===== header =====
  function init() {
    if (document.getElementById('tacek-header')) {
      return;
    }

    var environment = readEnvironment();
    var serverLocale = String(environment.locale || document.documentElement.lang || 'en').slice(0, 2);
    if (!isSupportedLocale(serverLocale)) {
      serverLocale = 'en';
    }

    // Language: ?kc_locale from the app → saved choice → Keycloak's choice
    var savedLocale = readStorage(LOCALE_KEY);
    var locale = isSupportedLocale(localeFromUrl) ? localeFromUrl
      : isSupportedLocale(savedLocale) ? savedLocale
      : serverLocale;
    writeStorage(LOCALE_KEY, locale);

    // Keycloak renders in the user's saved language, switch it once the page is ready
    var pendingLanguage = locale !== serverLocale ? locale : null;

    var appUrl = readAppUrl(environment);
    var serverUrl = String(environment.serverBaseUrl || window.location.origin).replace(/\/$/, '');
    var realmUrl = serverUrl + '/realms/' + encodeURIComponent(environment.realm || '');
    var accountUrl = realmUrl + '/account/';
    var passwordUrl = accountUrl + 'account-security/signing-in?tacek_action=password';
    var flagsUrl = readResourceUrl(environment) + 'img/flags/';

    // Browser tab icon: the app's paw (same file as ui/public/favicon.svg) instead of Keycloak's
    (function setFavicon() {
      document.querySelectorAll('link[rel~="icon"]').forEach(function (link) {
        link.parentNode.removeChild(link);
      });
      var icon = document.createElement('link');
      icon.rel = 'icon';
      icon.type = 'image/svg+xml';
      icon.href = readResourceUrl(environment) + 'img/favicon.svg';
      document.head.appendChild(icon);
    })();

    function menuLink(href, iconName, key) {
      return '<a class="th-item" role="menuitem" href="' + escapeHtml(href) + '">' +
        icon(iconName) + ' ' + text(key) + '</a>';
    }

    // menu link that leads to the app, updateAppLinks() adds the theme and language
    function appMenuLink(path, iconName, key) {
      return '<a class="th-item" role="menuitem" data-app-path="' + escapeHtml(path) + '">' +
        icon(iconName) + ' ' + text(key) + '</a>';
    }
    function themeItem(value, iconName, key) {
      return '<button type="button" class="th-btn th-item" role="menuitemradio" data-theme-value="' + value + '" aria-checked="false">' +
        icon(iconName) + ' ' + text(key) + icon('check', 'th-check') + '</button>';
    }

    function languageItem(language) {
      return '<button type="button" class="th-btn th-item" role="menuitemradio" data-language="' + language.code + '" aria-checked="false">' +
        '<img class="th-flag" src="' + escapeHtml(flagsUrl + language.flag + '.svg') + '" alt=""> ' +
        escapeHtml(language.label) + icon('check', 'th-check') + '</button>';
    }

    function mobileLink(path, iconName, key) {
      return '<li><a class="th-mobile-link" data-app-path="' + escapeHtml(path) + '">' +
        icon(iconName, 'th-i-2xl') + text(key) + '</a></li>';
    }

    var header = document.createElement('header');
    header.id = 'tacek-header';
    header.className = 'th-header';
    header.innerHTML =
      '<nav class="th-nav" data-t-aria="mainMenu">' +

        '<button type="button" class="th-btn th-icon-btn th-scale th-hamburger" data-action="mobile" ' +
          'aria-expanded="false" aria-controls="th-mobile-menu" data-t-aria="menu">' +
          '<span class="th-when-closed">' + icon('menu-2', 'th-i-2xl') + '</span>' +
          '<span class="th-when-open">' + icon('x', 'th-i-2xl') + '</span>' +
        '</button>' +

        '<a class="th-logo" data-app-path="/">' + icon('paw', 'th-logo-icon') + 'Taček</a>' +

        '<a class="th-link th-scale" data-app-path="/">' + icon('home', 'th-i-xl') + text('home') + '</a>' +
        '<a class="th-link th-scale" data-app-path="/products">' + icon('shopping-bag', 'th-i-xl') + text('products') + '</a>' +
        '<a class="th-link th-scale" data-app-path="/shops">' + icon('building-store', 'th-i-xl') + text('shops') + '</a>' +
        '<a class="th-link th-scale" data-app-path="/orders">' + icon('package', 'th-i-xl') + text('orders') + '</a>' +

        '<div class="th-right">' +
          '<div class="th-menu-wrap">' +
            '<button type="button" class="th-btn th-user th-scale th-active" aria-current="page" data-action="menu" ' +
              'aria-haspopup="menu" aria-expanded="false" aria-controls="th-profile-menu">' +
              icon('user', 'th-i-2xl') + '<span class="th-name"></span>' +
            '</button>' +
            '<div class="th-menu" id="th-profile-menu" role="menu" hidden>' +
              menuLink(accountUrl, 'id-badge', 'myProfile') +
              menuLink(passwordUrl, 'lock', 'changePassword') +
              appMenuLink('/?tacek_logout=1', 'logout', 'logout') +
            '</div>' +
          '</div>' +

          '<div class="th-menu-wrap">' +
            '<button type="button" class="th-btn th-icon-btn th-scale" data-action="menu" aria-haspopup="menu" ' +
              'aria-expanded="false" aria-controls="th-settings-menu" data-t-aria="settings">' +
              icon('settings', 'th-i-2xl') +
            '</button>' +
            '<div class="th-menu th-menu-wide" id="th-settings-menu" role="menu" hidden>' +
              '<p class="th-menu-label">' + text('theme') + '</p>' +
              '<div role="group">' +
                themeItem('light', 'sun', 'themeLight') +
                themeItem('dark', 'moon', 'themeDark') +
              '</div>' +
              '<hr class="th-menu-divider">' +
              '<p class="th-menu-label">' + text('language') + '</p>' +
              '<div role="group">' + LANGUAGES.map(languageItem).join('') + '</div>' +
            '</div>' +
          '</div>' +
        '</div>' +
      '</nav>' +

      '<nav id="th-mobile-menu" class="th-mobile" data-t-aria="mobileMenu" hidden>' +
        '<ul class="th-mobile-list">' +
          mobileLink('/', 'home', 'home') +
          mobileLink('/products', 'shopping-bag', 'products') +
          mobileLink('/shops', 'building-store', 'shops') +
          mobileLink('/orders', 'package', 'orders') +
        '</ul>' +
      '</nav>';

    document.body.insertBefore(header, document.body.firstChild);

    // Footer: same as the app's footer (ui/src/app/shared/layout/footer/footer.html)
    var footer = document.createElement('footer');
    footer.className = 'th-footer';
    footer.innerHTML = '<p class="th-footer-text">© ' + new Date().getFullYear() + ' Luka, Romana, Matej</p>';
    var appRoot = document.getElementById('app');
    document.body.insertBefore(footer, appRoot ? appRoot.nextSibling : null);

    var mobileButton = header.querySelector('[data-action="mobile"]');
    var mobileMenu = header.querySelector('#th-mobile-menu');
    var userButton = header.querySelector('[aria-controls="th-profile-menu"]');
    var nameElement = header.querySelector('.th-name');
    var openTrigger = null;

    function texts() {
      return TEXTS[locale];
    }

    function applyTexts() {
      var t = texts();
      header.querySelectorAll('[data-t]').forEach(function (element) {
        element.textContent = t[element.getAttribute('data-t')];
      });
      header.querySelectorAll('[data-t-aria]').forEach(function (element) {
        element.setAttribute('aria-label', t[element.getAttribute('data-t-aria')]);
      });
      header.querySelectorAll('[data-language]').forEach(function (item) {
        item.setAttribute('aria-checked', String(item.getAttribute('data-language') === locale));
      });
      document.documentElement.lang = locale;
      updateName();
      updateAppLinks();
      layoutProfileCards();
    }

    // Profile form → two cards: "Account & contact" (left) and "Delivery address" (right).
    // Fields are NOT moved (React owns them); we only mark them with a card, a row and a title,
    // and the CSS places them in a grid and draws the two card backgrounds behind them.
    var PERSONAL_RANK = { firstName: 1, lastName: 2, email: 3, phone: 4, username: 5, locale: 6 };

    function fieldKind(group) {
      if (group.querySelector('[id*="locale"], [name*="locale"], [for*="locale"]')) {
        return 'locale';
      }
      var input = group.querySelector('input, select, textarea');
      if (!input) {
        return null;
      }
      var name = input.getAttribute('name') || '';
      if (PERSONAL_RANK[name]) {
        return name;
      }
      if (input.type === 'tel' || /phone|mobil|tel|gsm/i.test(name + ' ' + (input.autocomplete || ''))) {
        return 'phone';
      }
      return 'address';
    }

    function setVar(element, name, value) {
      if (element.style.getPropertyValue(name) !== String(value)) {
        element.style.setProperty(name, String(value));
      }
    }

    function setAttr(element, name, value) {
      if (value === null) {
        if (element.hasAttribute(name)) {
          element.removeAttribute(name);
        }
      } else if (element.getAttribute(name) !== value) {
        element.setAttribute(name, value);
      }
    }

    function layoutProfileCards() {
      var groups = Array.prototype.slice.call(
        document.querySelectorAll('#app form .pf-v5-c-form__group:not(.pf-m-action)')
      );
      if (!groups.length) {
        return;
      }
      // the form itself is the grid: the wrappers between the form and the fields (Keycloak's
      // section grid / panel) get display:contents, so fields and the "Save" row are grid items
      var container = groups[0].closest('form');
      var sameForm = groups.every(function (group) { return group.closest('form') === container; });
      var action = container.querySelector('.pf-v5-c-form__group.pf-m-action');

      var personal = [];
      var address = [];
      groups.forEach(function (group) {
        var kind = fieldKind(group);
        if (kind === 'address') {
          address.push(group);
        } else {
          personal.push({ group: group, rank: PERSONAL_RANK[kind] || 4 });
        }
      });
      if (!sameForm || !address.length || !personal.length) {
        setAttr(container, 'data-tacek-cards', null);
        return;
      }
      personal.sort(function (a, b) { return a.rank - b.rank; });
      personal = personal.map(function (item) { return item.group; });

      groups.concat(action ? [action] : []).forEach(function (group) {
        for (var element = group.parentElement; element && element !== container; element = element.parentElement) {
          setAttr(element, 'data-tacek-flatten', '');
        }
      });

      var t = texts();
      setAttr(container, 'data-tacek-cards', '');
      setVar(container, '--tacek-personal-rows', personal.length);
      setVar(container, '--tacek-address-rows', address.length);
      setVar(container, '--tacek-address-start', personal.length + 1);
      if (action) {
        // desktop: right column, right under the address card; mobile: under both cards
        setVar(action, '--tacek-row', address.length + 1);
        setVar(action, '--tacek-row-m', personal.length + address.length + 1);

        // "Change password" button under "Save" (same target as the header menu item)
        var passwordLink = document.getElementById('tacek-password-link');
        if (!passwordLink) {
          passwordLink = document.createElement('a');
          passwordLink.id = 'tacek-password-link';
          passwordLink.className = 'tacek-password-link';
          passwordLink.href = passwordUrl;
        }
        if (passwordLink.previousSibling !== action) {
          action.parentNode.insertBefore(passwordLink, action.nextSibling);
        }
        if (passwordLink.textContent !== t.changePasswordPrompt) {
          passwordLink.textContent = t.changePasswordPrompt;
        }
        setVar(passwordLink, '--tacek-row', address.length + 2);
        setVar(passwordLink, '--tacek-row-m', personal.length + address.length + 2);
      }

      [[personal, 'personal', t.cardPersonal, 0], [address, 'address', t.cardAddress, personal.length]]
        .forEach(function (card) {
          card[0].forEach(function (group, index) {
            setAttr(group, 'data-tacek-card', card[1]);
            setAttr(group, 'data-tacek-title', index === 0 ? card[2] : null);
            setAttr(group, 'data-tacek-last', index === card[0].length - 1 ? '' : null);
            setVar(group, '--tacek-row', index + 1);
            setVar(group, '--tacek-row-m', card[3] + index + 1);
          });
        });
    }

    // Links back to the app carry the current theme and language (different origin, no shared storage)
    function updateAppLinks() {
      header.querySelectorAll('[data-app-path]').forEach(function (link) {
        var target = new URL(link.getAttribute('data-app-path'), appUrl);
        target.searchParams.set('tacek_theme', theme);
        target.searchParams.set('tacek_lang', locale);
        link.href = target.toString();
      });
    }

    function setMobileOpen(open) {
      mobileMenu.hidden = !open;
      mobileButton.setAttribute('aria-expanded', String(open));
      header.classList.toggle('th-mobile-open', open);
    }

    function menuOf(trigger) {
      return document.getElementById(trigger.getAttribute('aria-controls'));
    }

    function menuItems(menu) {
      return Array.prototype.slice.call(menu.querySelectorAll('.th-item'));
    }

    function closeMenu(returnFocus) {
      if (!openTrigger) {
        return;
      }
      menuOf(openTrigger).hidden = true;
      openTrigger.setAttribute('aria-expanded', 'false');
      if (returnFocus) {
        openTrigger.focus();
      }
      openTrigger = null;
    }

    function openMenu(trigger) {
      closeMenu(false);
      setMobileOpen(false);
      var menu = menuOf(trigger);
      menu.hidden = false;
      trigger.setAttribute('aria-expanded', 'true');
      openTrigger = trigger;
      var items = menuItems(menu);
      if (items.length) {
        items[0].focus();
      }
    }

    function renderTheme() {
      header.querySelectorAll('[data-theme-value]').forEach(function (item) {
        item.setAttribute('aria-checked', String(item.getAttribute('data-theme-value') === theme));
      });
      updateAppLinks();
    }

    function updateName() {
      var name = readGivenName();
      if (nameElement.textContent !== name) {
        nameElement.textContent = name;
      }
      userButton.setAttribute('aria-label', texts().profile + ': ' + name);
    }

    // Switches Keycloak's page language without a reload (account console listens for this event)
    function switchKeycloakLanguage(code) {
      window.dispatchEvent(new CustomEvent('languageChanged', { detail: { language: code } }));
    }

    function setLocale(code) {
      locale = code;
      writeStorage(LOCALE_KEY, code);
      applyTexts();
      switchKeycloakLanguage(code);
    }

    header.addEventListener('click', function (event) {
      var target = event.target.closest('button, a');
      if (!target) {
        return;
      }
      if (target === mobileButton) {
        setMobileOpen(mobileMenu.hidden);
        return;
      }
      if (target.getAttribute('data-action') === 'menu') {
        if (openTrigger === target) {
          closeMenu(false);
        } else {
          openMenu(target);
        }
        return;
      }
      if (target.hasAttribute('data-theme-value')) {
        theme = target.getAttribute('data-theme-value');
        writeStorage(THEME_KEY, theme);
        applyTheme();
        renderTheme();
        closeMenu(true);
        return;
      }
      if (target.hasAttribute('data-language')) {
        setLocale(target.getAttribute('data-language'));
        closeMenu(true);
      }
    });

    // Close an open menu on click outside
    document.addEventListener('click', function (event) {
      if (openTrigger && !openTrigger.parentElement.contains(event.target)) {
        closeMenu(false);
      }
    });

    // Keyboard: Escape closes, arrows move inside the menu, Tab leaves it
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape') {
        if (openTrigger) {
          closeMenu(true);
        } else if (!mobileMenu.hidden) {
          setMobileOpen(false);
          mobileButton.focus();
        }
        return;
      }
      if (!openTrigger) {
        return;
      }
      var items = menuItems(menuOf(openTrigger));
      var index = items.indexOf(document.activeElement);

      if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
        event.preventDefault();
        var next = event.key === 'ArrowDown'
          ? (index + 1) % items.length
          : (index <= 0 ? items.length - 1 : index - 1);
        items[next].focus();
      } else if (event.key === 'Home' || event.key === 'End') {
        event.preventDefault();
        items[event.key === 'Home' ? 0 : items.length - 1].focus();
      } else if (event.key === 'Tab') {
        closeMenu(false);
      }
    });

    // ===== "Cancel" button of the profile form: visible only when something was changed =====
    var trackedForm = null;
    var formSnapshot = null;

    function profileForm() {
      return document.querySelector('#app .pf-v5-c-page__main form');
    }

    function readFormState(form) {
      var parts = [];
      form.querySelectorAll('input, select, textarea').forEach(function (field) {
        if (field.type === 'hidden') {
          return;
        }
        var value = (field.type === 'checkbox' || field.type === 'radio') ? field.checked : field.value;
        parts.push((field.name || field.id) + '=' + value);
      });
      // dropdowns (e.g. language) show the selected value as text
      form.querySelectorAll('.pf-v5-c-menu-toggle').forEach(function (toggle) {
        parts.push('toggle=' + toggle.textContent.trim());
      });
      return parts.join('\n');
    }

    // Remember the values when the user first enters the form (data is loaded by then)
    function rememberFormState(event) {
      var form = profileForm();
      if (form && form !== trackedForm && form.contains(event.target)) {
        trackedForm = form;
        formSnapshot = readFormState(form);
      }
    }

    function updateCancelButton() {
      var form = profileForm();
      if (!form) {
        return;
      }
      var cancel = form.querySelector('[data-testid="cancel"]') ||
        form.querySelector('.pf-v5-c-form__actions .pf-v5-c-button.pf-m-link');
      if (!cancel) {
        return;
      }
      var changed = form === trackedForm && readFormState(form) !== formSnapshot;
      if (changed) {
        cancel.style.removeProperty('display');
      } else {
        cancel.style.setProperty('display', 'none', 'important');
      }
    }

    document.addEventListener('focusin', rememberFormState, true);
    document.addEventListener('pointerdown', rememberFormState, true);
    document.addEventListener('input', updateCancelButton, true);
    document.addEventListener('change', updateCancelButton, true);
    // after a click (e.g. "Cancel" resets the values, or a language is picked) check again
    document.addEventListener('click', function () {
      window.setTimeout(updateCancelButton, 50);
    }, true);

    // "Change password" from our header:
    // 1. The header opens the account console with ?tacek_action=password and we save
    //    PASSWORD_KEY in sessionStorage (see the top of this file).
    // 2. On the "Signing in" page this script clicks Keycloak's "Update" button for the
    //    password, which opens the same update-password form as the app's "Change password".
    // 3. After saving/cancelling, Keycloak returns to the profile (not to "Signing in").
    // If the button does not appear within 8 s, we stop waiting (stopPasswordRedirect),
    // so the user is never stuck on the "redirecting" screen.
    var PASSWORD_TIMEOUT_MS = 8000;

    function stopPasswordRedirect() {
      pendingPasswordChange = false;
      try { sessionStorage.removeItem(PASSWORD_KEY); } catch (e) { /* storage blocked */ }
      document.documentElement.classList.remove('tacek-redirecting');
    }

    if (pendingPasswordChange) {
      window.setTimeout(stopPasswordRedirect, PASSWORD_TIMEOUT_MS);
    }

    // Keycloak 26 SigningIn.tsx: <DataList data-testid="password/credential-list"> … <Button data-testrole="update">
    function findPasswordUpdateButton() {
      return document.querySelector('#app [data-testid="password/credential-list"] [data-testrole="update"]');
    }

    function openPasswordForm() {
      if (!pendingPasswordChange) {
        return;
      }
      var button = findPasswordUpdateButton();
      if (button) {
        try { sessionStorage.removeItem(PASSWORD_KEY); } catch (e) { /* storage blocked */ }
        pendingPasswordChange = false;
        // keycloak-js returns to location.href after the password form ("Cancel" or "Save"),
        // so point it at the profile page instead of the "Signing in" subpage
        window.history.replaceState(window.history.state, '', accountUrl);
        button.click();
      }
    }

    // The account console loads later: then update the name and switch its language once
    function onAppChange() {
      updateName();
      layoutProfileCards();
      updateCancelButton();
      handleSaved();
      openPasswordForm();
      if (passwordChangedNotice && document.querySelector('#app .pf-v5-c-page')) {
        passwordChangedNotice = false;
        showSavedNotice('passwordChanged');
      }
      if (pendingLanguage && document.querySelector('#app .pf-v5-c-page')) {
        switchKeycloakLanguage(pendingLanguage);
        pendingLanguage = null;
      }
    }

    var scheduled = false;
    new MutationObserver(function () {
      if (scheduled) {
        return;
      }
      scheduled = true;
      window.requestAnimationFrame(function () {
        scheduled = false;
        onAppChange();
      });
    // whole body: Keycloak's alerts are rendered outside #app (PatternFly toast portal)
    }).observe(document.body, { childList: true, subtree: true, characterData: true });

    // Green notice under the header (like the app's error banner)
    var currentNotice = null;

    function showSavedNotice(textKey) {
      textKey = textKey || 'saved';
      removeElement(currentNotice);

      var notice = document.createElement('div');
      currentNotice = notice;
      notice.className = 'th-notice';
      notice.setAttribute('role', 'status');
      notice.innerHTML =
        '<div class="th-notice-inner">' +
          icon('circle-check', 'th-i-2xl') +
          '<p class="th-notice-text"></p>' +
          '<button type="button" class="th-btn th-notice-close">' + icon('x', 'th-i-xl') + '</button>' +
        '</div>';
      header.appendChild(notice);

      var closeButton = notice.querySelector('.th-notice-close');
      closeButton.setAttribute('aria-label', texts().close);

      var hideNotice = removeElement.bind(null, notice);

      closeButton.addEventListener('click', hideNotice);
      window.setTimeout(hideNotice, NOTICE_TIME_MS);
      // Text is added after the element exists, so screen readers announce it
      window.requestAnimationFrame(function () {
        notice.querySelector('.th-notice-text').textContent = texts()[textKey];
      });
    }

    // Keycloak shows a green success alert after saving: that is our signal (independent of request details).
    // The header name is updated from the saved form and our notice replaces Keycloak's alert.
    function handleSaved() {
      var successAlert = document.querySelector('.pf-v5-c-alert.pf-m-success:not([data-tacek-seen])');
      if (!successAlert) {
        return;
      }
      successAlert.setAttribute('data-tacek-seen', '');

      var firstNameInput = document.querySelector('#app input[name="firstName"]');
      if (firstNameInput && firstNameInput.value.trim()) {
        accountUser = accountUser || {};
        accountUser.firstName = firstNameInput.value.trim();
      }
      updateName();

      // saved values are the new starting point for the "Cancel" button
      trackedForm = null;
      formSnapshot = null;
      updateCancelButton();

      showSavedNotice();
    }

    onAccountUser = updateName;
    // Language saved in the profile form: switch header + Keycloak page to it
    function handleLocaleSaved(code) {
      if (isSupportedLocale(code) && code !== locale) {
        setLocale(code);
      }
    }
    onLocaleSaved = handleLocaleSaved;
    renderTheme();
    onAppChange();
    Promise.all(LANGUAGES.map(function (language) {
      return loadTexts(environment, language.code);
    })).then(applyTexts);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
