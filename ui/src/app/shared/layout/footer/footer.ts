import { Component, inject } from '@angular/core';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { KeycloakService } from '../../../core/services/keycloak.service';
import { LanguageService } from '../../../core/services/language.service';
import { ThemeService } from '../../../core/services/theme.service';

@Component({
  imports: [RouterLink, TranslatePipe],
  selector: 'app-footer',
  styleUrl: './footer.css',
  templateUrl: './footer.html',
})
export class Footer {
  private keycloakService: KeycloakService = inject(KeycloakService);
  private languageService: LanguageService = inject(LanguageService);
  private themeService: ThemeService = inject(ThemeService);

  readonly year = new Date().getFullYear();

  isLoggedIn(): boolean {
    return this.keycloakService.isLoggedIn();
  }

  openProfile(): void {
    this.keycloakService.openAccount(
      this.languageService.getCurrentLanguage(),
      this.themeService.isDark() ? 'dark' : 'light',
    );
  }

  scrollToTop(): void {
    const reduceMotion = window.matchMedia?.('(prefers-reduced-motion: reduce)').matches ?? false;
    window.scrollTo({ top: 0, behavior: reduceMotion ? 'auto' : 'smooth' });
  }
}