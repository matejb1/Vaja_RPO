import { Service, effect, signal } from '@angular/core';
import { takeUrlParam } from '../../utils/url-param';

const STORAGE_KEY = 'app-theme-dark';
const THEME_URL_PARAM = 'tacek_theme';

@Service()
export class ThemeService {
  private readonly darkMode = signal<boolean>(this.initial());

  constructor() {
    effect(() => {
      document.documentElement.dataset['theme'] = this.darkMode() ? 'dark' : 'light';
      localStorage.setItem(STORAGE_KEY, String(this.darkMode()));
    });
  }

  isDark(): boolean {
    return this.darkMode();
  }

  setDark(value: boolean): void {
    this.darkMode.set(value);
  }

  toggle(): void {
    this.darkMode.update(dark => !dark);
  }

  // Order: theme from the Keycloak profile (URL) → saved choice → system setting
  private initial(): boolean {
    const fromProfile = takeUrlParam(THEME_URL_PARAM);
    if (fromProfile === 'dark' || fromProfile === 'light') {
      return fromProfile === 'dark';
    }

    const saved = localStorage.getItem(STORAGE_KEY);
    if (saved !== null) {
      return saved === 'true';
    }
    return window.matchMedia('(prefers-color-scheme: dark)').matches;
  }
}