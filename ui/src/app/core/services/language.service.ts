import { inject, Service, signal } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { KeycloakService } from './keycloak.service';
import { takeUrlParam } from '../../utils/url-param';

const LANGUAGE_KEY = 'app-language';
const APPLIED_SESSION_KEY = 'app-language-session';
const LANGUAGE_URL_PARAM = 'tacek_lang';
const SUPPORTED_LANGUAGES = ['sl', 'en', 'de'];

@Service()
export class LanguageService {

  private translate: TranslateService = inject(TranslateService);
  private keycloakService: KeycloakService = inject(KeycloakService);
  private language = signal<string>('en');

  getCurrentLanguage(): string {
    return this.language();
  }

  // Order: language from the Keycloak profile (URL) → language of a new login → saved choice → English
  constructor() {
    const fromProfile = this.languageFromProfile();
    const preferred = this.preferredLanguageForNewSession();
    const saved = localStorage.getItem(LANGUAGE_KEY);
    this.setLanguage(fromProfile ?? preferred ?? saved ?? 'en');
  }

  setLanguage(lang: string): void {
    this.translate.use(lang).subscribe({
      next: () => {
        this.language.set(lang);
        localStorage.setItem(LANGUAGE_KEY, lang);
      },
      error: (error) => {
        console.error('Language loading failed:', error);
      }
    });
  }

  private languageFromProfile(): string | null {
    const lang = takeUrlParam(LANGUAGE_URL_PARAM);
    return lang !== null && SUPPORTED_LANGUAGES.includes(lang) ? lang : null;
  }

  private preferredLanguageForNewSession(): string | null {
    const sessionId = this.keycloakService.getSessionId();
    const locale = this.keycloakService.getLocale();

    if (!sessionId || !locale || !SUPPORTED_LANGUAGES.includes(locale)) {
      return null;
    }
    if (localStorage.getItem(APPLIED_SESSION_KEY) === sessionId) {
      return null;
    }
    localStorage.setItem(APPLIED_SESSION_KEY, sessionId);
    return locale;
  }
}