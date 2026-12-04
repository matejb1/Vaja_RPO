// Logout confirmation page: adds a "No" button next to "Log out".
(function () {
  'use strict';

  var APP_URL_FALLBACK = 'http://localhost:4200';
  var APP_URL_KEY = 'tacek-app-url';
  var LABELS = { sl: 'Ne', en: 'No', de: 'Nein' };

  function readAppUrl() {
    var saved = null;
    try { saved = localStorage.getItem(APP_URL_KEY); } catch (e) { /* storage blocked */ }
    // Keycloak's own origin is never the app
    return saved && saved !== window.location.origin ? saved : APP_URL_FALLBACK;
  }

  function goBack() {
    if (document.referrer && window.history.length > 1) {
      window.history.back();
    } else {
      window.location.assign(readAppUrl());
    }
  }

  function addCancelButton() {
    var logoutButton = document.getElementById('kc-logout');
    if (!logoutButton || document.getElementById('tacek-logout-cancel')) {
      return;
    }

    var lang = (document.documentElement.lang || 'en').slice(0, 2);
    var cancelButton = document.createElement('button');
    cancelButton.type = 'button';
    cancelButton.id = 'tacek-logout-cancel';
    cancelButton.className = 'pf-v5-c-button pf-m-secondary';
    cancelButton.textContent = LABELS[lang] || LABELS.en;
    cancelButton.addEventListener('click', goBack);

    var actions = document.createElement('div');
    actions.className = 'tacek-logout-actions';
    logoutButton.parentNode.insertBefore(actions, logoutButton);
    actions.appendChild(cancelButton);
    actions.appendChild(logoutButton);
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', addCancelButton);
  } else {
    addCancelButton();
  }
})();
