import { Component, ElementRef, inject, input } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { CartService } from '../../core/services/cart.service';

@Component({
  selector: 'app-add-to-cart-button',
  imports: [TranslatePipe],
  templateUrl: './add-to-cart-button.html',
  styleUrl: './add-to-cart-button.css',
})
export class AddToCartButton {
  private readonly cart: CartService = inject(CartService);
  private readonly element: ElementRef<HTMLElement> = inject(ElementRef);

  readonly itemId = input.required<number>();

  add(): void {
    // the middle of the button, the kibble flies from here into the cart
    const { left, top, width, height } = this.element.nativeElement.getBoundingClientRect();
    this.cart.add(this.itemId(), { x: left + width / 2, y: top + height / 2 });
  }
}