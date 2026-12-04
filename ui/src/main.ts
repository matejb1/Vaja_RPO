import { bootstrapApplication } from '@angular/platform-browser';
import { appConfig } from './app/app.config';
import { App } from './app/app';
import { capturePasswordChange } from './app/utils/password-change';

// must run before Keycloak starts (it removes Keycloak's result from the URL)
capturePasswordChange();

bootstrapApplication(App, appConfig)
  .catch((err) => console.error(err));
