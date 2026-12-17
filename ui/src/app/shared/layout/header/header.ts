import { Component, ElementRef, inject, signal, viewChild } from '@angular/core';
import { RouterLink, RouterLinkActive, NavigationEnd, Router } from '@angular/router';
import { CdkMenu, CdkMenuGroup, CdkMenuItem, CdkMenuItemRadio, CdkMenuTrigger } from '@angular/cdk/menu';
import { TranslatePipe } from '@ngx-translate/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { filter } from 'rxjs';
import { ThemeService } from '../../../core/services/theme.service';
import { LanguageService } from '../../../core/services/language.service';
import { KeycloakService, ThemeName } from '../../../core/services/keycloak.service';
import { StoreService } from '../../../core/services/store.service';

interface LanguageOption {
  code: string;
  label: string;
  flag: string;
}

@Component({
  selector: 'app-header',
  imports: [RouterLink, RouterLinkActive, CdkMenuTrigger, CdkMenu, CdkMenuItem, CdkMenuItemRadio, CdkMenuGroup, TranslatePipe],
  templateUrl: './header.html',
  host: { '(document:keydown.escape)': 'onEscape()' },
})
export class Header {
  private themeService: ThemeService = inject(ThemeService);
  private languageService: LanguageService = inject(LanguageService);
  private keycloakService: KeycloakService = inject(KeycloakService);
  private store: StoreService = inject(StoreService);
  private router: Router = inject(Router);
  private mobileMenuOpen = signal<boolean>(false);
  private menuButton = viewChild<ElementRef<HTMLButtonElement>>('menuButton');

  //code for logo animation
  readonly logoPlaying = signal<boolean>(false);

  readonly languages: LanguageOption[] = [
    { code: 'sl', label: 'Slovenščina', flag: 'si' },
    { code: 'en', label: 'English', flag: 'gb' },
    { code: 'de', label: 'Deutsch', flag: 'de' },
  ];

  constructor() {
    this.router.events
      .pipe(
        filter(event => event instanceof NavigationEnd),
        takeUntilDestroyed(),
      )
      .subscribe(() => this.closeMobileMenu());
  }

  // logo animation: wiggle the paw on hover or click
  playLogo(): void {
    this.logoPlaying.set(true);
  }


  isMobileMenuOpen(): boolean {
    return this.mobileMenuOpen();
  }

  toggleMobileMenu(): void {
    this.mobileMenuOpen.update(open => !open);
  }

  closeMobileMenu(): void {
    this.mobileMenuOpen.set(false);
  }

  onEscape(): void {
    if (!this.mobileMenuOpen()) {
      return;
    }
    this.closeMobileMenu();
    this.menuButton()?.nativeElement.focus();
  }

  isDark(): boolean {
    return this.themeService.isDark();
  }

  setDark(value: boolean): void {
    this.themeService.setDark(value);
  }

  isCurrentLanguage(code: string): boolean {
    return this.languageService.getCurrentLanguage() === code;
  }

  setLanguage(code: string): void {
    this.languageService.setLanguage(code);
  }

  isLoggedIn(): boolean {
    return this.keycloakService.isLoggedIn();
  }

  givenName(): string {
    return this.store.user()?.firstName ?? '';
  }

  login(): void {
    this.keycloakService.login(this.languageService.getCurrentLanguage(), this.currentTheme());
  }

  openProfile(): void {
    this.keycloakService.openAccount(this.languageService.getCurrentLanguage(), this.currentTheme());
  }

  changePassword(): void {
    this.keycloakService.changePassword(this.languageService.getCurrentLanguage(), this.currentTheme());
  }

  logout(): void {
    this.keycloakService.logout(this.languageService.getCurrentLanguage(), this.currentTheme());
  }

  private currentTheme(): ThemeName {
    return this.isDark() ? 'dark' : 'light';
  }
}