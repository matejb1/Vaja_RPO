import { Location } from '@angular/common';
import { Component, inject } from '@angular/core';
import { Router, RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { CartService } from '../../core/services/cart.service';
import { CartLine } from '../../shared/cart-line/cart-line';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { StoreService } from '../../core/services/store.service';

@Component({
  imports: [TranslatePipe, RouterLink, CartLine, LocalizedNumberPipe],
  selector: 'app-cart-page',
  styleUrl: './cart-page.css',
  templateUrl: './cart-page.html',
})
export class CartPage {
  private readonly cart: CartService = inject(CartService);
  private readonly location: Location = inject(Location);
  private readonly router: Router = inject(Router);

  // false when the cart was opened directly (link, refresh), then there is no page to go back to
  private readonly hasPreviousPage = !!this.router.currentNavigation()?.previousNavigation;

  readonly items = this.cart.items;
  readonly loaded = this.cart.loaded;
  readonly totalVat = this.cart.totalVat;
  readonly totalNoVat = this.cart.totalNoVat;
  readonly totalWithDelivery = this.cart.totalWithDelivery;
  readonly deliveryPrice = inject(StoreService).deliveryPrice;

  goBack(): void {
    if (this.hasPreviousPage) {
      this.location.back();
    } else {
      this.router.navigateByUrl('/products');
    }
  }
}