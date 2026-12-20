import { Component, computed, input, output } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemDTO } from '../../api';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { toPngDataUrl } from '../../utils/image-utils';
import { RouterLink } from '@angular/router';
import { AddToCartButton } from '../add-to-cart-button/add-to-cart-button';

@Component({
  selector: 'app-product-card',
  imports: [TranslatePipe, LocalizedNumberPipe, RouterLink, AddToCartButton],
  templateUrl: './product-card.html',  styleUrl: './product-card.css',
})
export class ProductCard {
  readonly item = input.required<ItemDTO>();
  readonly addToCart = output<ItemDTO>();

  readonly inStock = computed(() => (this.item().stock ?? 0) > 0);
  readonly imageSrc = computed(() => toPngDataUrl(this.item().image));
}