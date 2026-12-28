import { NgTemplateOutlet } from '@angular/common';
import { afterNextRender, Component, computed, ElementRef, inject, Injector, linkedSignal, signal } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { Router, RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { CartService, Point } from '../../core/services/cart.service';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { CartLine } from '../cart-line/cart-line';
import { StoreService } from '../../core/services/store.service';

// A piece of pet food that flies into the cart along an SVG path
interface Kibble {
  id: number;
  path: string;
}

// Cart on the right side of the screen: opens a list on larger screens, leads to the cart page on mobile
@Component({
  selector: 'app-floating-cart',
  imports: [NgTemplateOutlet, RouterLink, TranslatePipe, LocalizedNumberPipe, CartLine],
  templateUrl: './floating-cart.html',
  styleUrl: './floating-cart.css',
  host: {
    '(document:click)': 'closeOnOutsideClick($event)',
    '(document:keydown.escape)': 'close()',
  },
})
export class FloatingCart {
  private readonly cart: CartService = inject(CartService);
  private readonly router: Router = inject(Router);
  private readonly element: ElementRef<HTMLElement> = inject(ElementRef);
  private readonly injector: Injector = inject(Injector);

  readonly items = this.cart.items;
  readonly count = this.cart.count;
  readonly totalWithDelivery = this.cart.totalWithDelivery;
  readonly deliveryPrice = inject(StoreService).deliveryPrice;

  // also hidden while ordering
  readonly onCartPage = computed(() =>
    ['/cart', '/checkout'].includes(this.router.lastSuccessfulNavigation()?.finalUrl?.toString().split('?')[0] ?? ''));
  readonly visible = computed(() => this.count() > 0 && !this.onCartPage());

  // closed again every time the cart appears or disappears
  readonly isOpen = linkedSignal({ source: this.visible, computation: () => false });

  readonly kibbles = signal<Kibble[]>([]);
  private nextKibbleId = 0;

  constructor() {
    this.cart.load();

    // waits for the render, because the cart appears only after the first item is added
    this.cart.added
      .pipe(takeUntilDestroyed())
      .subscribe(from => afterNextRender(() => this.throwKibble(from), { injector: this.injector }));
  }

  open(): void {
    this.isOpen.set(true);
  }

  close(): void {
    this.isOpen.set(false);
  }

  // the kibble landed: remove it and let the cart bounce
  catchKibble(id: number): void {
    this.kibbles.update(kibbles => kibbles.filter(kibble => kibble.id !== id));
    this.findIcon()?.animate({ scale: [1, 1.2, 1] }, { duration: 300, easing: 'ease-out' });
  }

  closeOnOutsideClick(event: MouseEvent): void {
    // composedPath also knows elements that were just removed, e.g. the remove button
    if (!event.composedPath().includes(this.element.nativeElement)) {
      this.close();
    }
  }

  // from the clicked button in a curve to the cart icon
  private async throwKibble(from: Point): Promise<void> {
    // a cart that is just popping in is not in its final place yet
    const cart = this.element.nativeElement.querySelector('aside');
    await Promise.allSettled(cart?.getAnimations().map(animation => animation.finished) ?? []);

    const icon = this.findIcon();
    if (!icon || window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      return;
    }
    const { left, top, width, height } = icon.getBoundingClientRect();
    const endX = left + width / 2;
    const endY = top + height / 2;

    const path = `path("M ${from.x} ${from.y} Q ${from.x} ${endY} ${endX} ${endY}")`;
    this.kibbles.update(kibbles => [...kibbles, { id: this.nextKibbleId++, path }]);
  }

  // there are two icons (mobile and larger screens), only one of them is visible
  private findIcon(): HTMLElement | undefined {
    return Array.from(this.element.nativeElement.querySelectorAll<HTMLElement>('.cart-target'))
      .find(icon => icon.getClientRects().length > 0);
  }
}