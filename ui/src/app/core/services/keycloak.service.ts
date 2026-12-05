import { inject, Service } from "@angular/core";
import Keycloak from 'keycloak-js';

export type ThemeName = 'light' | 'dark';

@Service()
export class KeycloakService {
    keycloak: Keycloak = inject(Keycloak);

    // Opens the Keycloak login page in the app language and theme
    async login(locale?: string, theme?: ThemeName): Promise<void> {
        const loginUrl = await this.keycloak.createLoginUrl({ locale });
        this.redirectWithTheme(loginUrl, theme);
    }

    // Opens the Keycloak "new password" page, after saving Keycloak returns to the app
    async changePassword(locale?: string, theme?: ThemeName): Promise<void> {
        const loginUrl = await this.keycloak.createLoginUrl({ locale, action: 'UPDATE_PASSWORD' });
        this.redirectWithTheme(loginUrl, theme);
    }

    // Opens the Keycloak profile page in the app language and theme
    openAccount(locale?: string, theme?: ThemeName): void {
        const accountUrl = new URL(this.keycloak.createAccountUrl());
        if (locale) {
            accountUrl.searchParams.set('kc_locale', locale);
        }
        if (theme) {
            accountUrl.searchParams.set('tacek_theme', theme);
        }
        window.location.assign(accountUrl.toString());
    }

    // Opens Keycloak's "Do you want to log out?" page (without id_token_hint Keycloak asks first)
    logout(locale?: string, theme?: ThemeName): void {
        const logoutUrl = new URL(this.keycloak.createLogoutUrl({ redirectUri: window.location.origin }));
        logoutUrl.searchParams.delete('id_token_hint');
        if (locale) {
            logoutUrl.searchParams.set('ui_locales', locale);
        }
        this.redirectWithTheme(logoutUrl.toString(), theme);
    }

    isLoggedIn(): boolean {
        return this.keycloak.authenticated ?? false;
    }

    // Gets given name, else get username, else return empty string
    getGivenName(): string {
        const token = this.keycloak.tokenParsed;
        return token?.['given_name'] ?? token?.['preferred_username'] ?? '';
    }

    // get lang (locale) from token else null
    getLocale(): string | null {
        return this.keycloak.tokenParsed?.['locale'] ?? null;
    }

    // get session id from token else null
    getSessionId(): string | null {
        return this.keycloak.sessionId ?? null;
    }

    private redirectWithTheme(url: string, theme?: ThemeName): void {
        const target = new URL(url);
        if (theme) {
            target.searchParams.set('tacek_theme', theme);
        }
        window.location.assign(target.toString());
    }
}