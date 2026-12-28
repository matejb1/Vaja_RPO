import { Component, inject, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { ErrorDialogComponent } from './shared/error-dialog-component/error-dialog-component';
import { Header } from './shared/layout/header/header';
import { Footer } from './shared/layout/footer/footer';
import { SuccessNotice } from './shared/success-notice/success-notice';
import { ThemeService } from './core/services/theme.service';
import {FloatingCart } from './shared/floating-cart/floating-cart';

@Component({
  imports: [RouterOutlet, ErrorDialogComponent, SuccessNotice, Header, Footer, FloatingCart],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('Taček');
  private themeService: ThemeService = inject(ThemeService);
}