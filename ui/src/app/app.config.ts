import { ApplicationConfig, inject, provideAppInitializer, provideBrowserGlobalErrorListeners } from '@angular/core';
import { provideRouter } from '@angular/router';
import { routes } from './app.routes';
import { provideDefaultClient } from './api';
import { HTTP_INTERCEPTORS, provideHttpClient, withInterceptors } from '@angular/common/http';
import { createInterceptorCondition, INCLUDE_BEARER_TOKEN_INTERCEPTOR_CONFIG, IncludeBearerTokenCondition, includeBearerTokenInterceptor, provideKeycloak } from 'keycloak-angular';
import { provideTranslateService } from '@ngx-translate/core';
import { provideTranslateHttpLoader } from '@ngx-translate/http-loader';
import { RuleViolationInterceptor } from './core/errors/rule-violation-response.interceptor';
import { bootstrapApplication } from '@angular/platform-browser';
import { StartupService } from './core/services/startup.service';
import Keycloak from 'keycloak-js';
import { from, switchMap } from 'rxjs';

export const appConfig: ApplicationConfig = {
  providers: [
    provideBrowserGlobalErrorListeners(),
    provideRouter(routes),

    provideDefaultClient({
      basePath: "http://localhost:8081",
    }),

    provideHttpClient( withInterceptors([includeBearerTokenInterceptor, RuleViolationInterceptor]) ),
    {
      provide: INCLUDE_BEARER_TOKEN_INTERCEPTOR_CONFIG,
      useValue: [
        createInterceptorCondition<IncludeBearerTokenCondition>({
          urlPattern: /^http:\/\/localhost:8081\/.*/
        })
      ]
    },

    provideKeycloak({
      config: {
        url: 'http://localhost:8080',
        realm: 'eshop',
        clientId: 'frontend'
      }
    }),

    provideTranslateService({
      loader: provideTranslateHttpLoader({
        prefix: './i18n/',
        suffix: '.json'
      }),
      lang: 'en',
      fallbackLang: 'en'
    }),

    provideAppInitializer(() => {
      const startup = inject(StartupService);
      return from(inject(Keycloak).init({ onLoad: 'login-required', checkLoginIframe: false, pkceMethod: 'S256' }))
        .pipe(switchMap(() => startup.init()));
    }),

  ]
};
