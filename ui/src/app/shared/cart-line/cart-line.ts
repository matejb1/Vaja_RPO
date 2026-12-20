import { Component, computed, inject, input } from '@angular/core';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { CartItemDetailDTO } from '../../api';
import { CartService } from '../../core/services/cart.service';
import { toPngDataUrl } from '../../utils/image-utils';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';

// One item in the cart, used in the floating cart and on the cart page
@Component({
  selector: 'app-cart-line',
  imports: [TranslatePipe, RouterLink, LocalizedNumberPipe],
  templateUrl: './cart-line.html',
  styleUrl: './cart-line.css',
})
export class CartLine {
  private readonly cart: CartService = inject(CartService);

  readonly item = input.required<CartItemDetailDTO>();
    // the cart page also shows the price without VAT
  readonly detailed = input<boolean>(false);

  readonly itemId = computed(() => this.item().itemId ?? 0);
  readonly imageSrc = computed(() => toPngDataUrl(this.item().image));
  readonly canIncrease = computed(() => this.cart.canIncrease(this.item()));
  readonly canDecrease = computed(() => this.cart.canDecrease(this.item()));

  increase(): void {
    this.cart.increase(this.itemId());
  }

  decrease(): void {
    this.cart.decrease(this.itemId());
  }

  remove(): void {
    this.cart.remove(this.itemId());
  }
}