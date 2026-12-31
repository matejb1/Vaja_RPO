import { bootstrapApplication } from '@angular/platform-browser';
import { createAppConfig } from './app/app.config';
import { App } from './app/app';
import { capturePasswordChange } from './app/utils/password-change';
import { loadRuntimeConfig } from './app/core/config/app-config';

// must run before Keycloak starts (it removes Keycloak's result from the URL)
capturePasswordChange();

// config.json must be loaded before bootstrap (Keycloak needs the URL when providers are registered)
loadRuntimeConfig()
  .then((config) => bootstrapApplication(App, createAppConfig(config)))
  .catch((err) => console.error(err));
