import { ApplicationConfig, inject, provideAppInitializer, provideBrowserGlobalErrorListeners } from '@angular/core';
import { provideRouter, withPreloading, PreloadAllModules, withViewTransitions, withInMemoryScrolling, isActive, Router, ViewTransitionInfo } from '@angular/router';
import { routes } from './app.routes';
import { provideDefaultClient } from './api';
import { HTTP_INTERCEPTORS, provideHttpClient, withInterceptors } from '@angular/common/http';
import { createInterceptorCondition, INCLUDE_BEARER_TOKEN_INTERCEPTOR_CONFIG, IncludeBearerTokenCondition, includeBearerTokenInterceptor, provideKeycloak } from 'keycloak-angular';
import { provideTranslateService } from '@ngx-translate/core';
import { provideTranslateHttpLoader } from '@ngx-translate/http-loader';
import { RuleViolationInterceptor } from './core/errors/rule-violation-response.interceptor';
import { CredentialsInterceptor } from './core/http/credentials.interceptor';
import { environment } from '../environments/environment';
import { bootstrapApplication } from '@angular/platform-browser';
import { StartupService } from './core/services/startup.service';
import Keycloak from 'keycloak-js';
import { from, switchMap } from 'rxjs';
import { registerLocaleData } from '@angular/common';
import localeSl from '@angular/common/locales/sl';
import localeDe from '@angular/common/locales/de';


registerLocaleData(localeSl);
registerLocaleData(localeDe);

const escapeRegExp = (s: string) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
// changing filters only changes the URL of the same page, so the page animation is not needed
const skipForSamePage = ({ transition }: ViewTransitionInfo) => {
  const router = inject(Router);
  const targetUrl = router.currentNavigation()?.finalUrl;
  if (targetUrl && isActive(targetUrl, router, { paths: 'exact', matrixParams: 'exact', fragment: 'ignored', queryParams: 'ignored' })()) {
    transition.skipTransition();
  }
};


export const appConfig: ApplicationConfig = {
  providers: [
    provideBrowserGlobalErrorListeners(),
    provideRouter(routes, withViewTransitions({ onViewTransitionCreated: skipForSamePage }), withPreloading(PreloadAllModules), withInMemoryScrolling({ scrollPositionRestoration: 'top' })),
    provideDefaultClient({
      basePath: environment.apiUrl,
    }),

    provideHttpClient( withInterceptors([CredentialsInterceptor, includeBearerTokenInterceptor, RuleViolationInterceptor]) ),
    {
      provide: INCLUDE_BEARER_TOKEN_INTERCEPTOR_CONFIG,
      useValue: [
        createInterceptorCondition<IncludeBearerTokenCondition>({
          urlPattern: new RegExp('^' + escapeRegExp(environment.apiUrl) + '/.*')
        })
      ]
    },

    provideKeycloak({
      config: environment.keycloak.config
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
      return from(inject(Keycloak).init(environment.keycloak.initOptions))
        .pipe(switchMap(() => startup.init()));
    }),

  ]
};
