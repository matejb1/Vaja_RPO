import { Component, computed, inject, input } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemDTO } from '../../api';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { toPngDataUrl } from '../../utils/image-utils';
import { RouterLink } from '@angular/router';
import { AddToCartButton } from '../add-to-cart-button/add-to-cart-button';
import { LanguageService } from '../../core/services/language.service';
import { getShortDescription } from '../../utils/item-utils';

@Component({
  selector: 'app-product-card',
  imports: [TranslatePipe, LocalizedNumberPipe, RouterLink, AddToCartButton],
  templateUrl: './product-card.html',  styleUrl: './product-card.css',
})
export class ProductCard {
  private readonly languageService: LanguageService = inject(LanguageService);

  readonly item = input.required<ItemDTO>();

  // changes together with the selected language
  readonly shortDescription = computed(() => getShortDescription(this.item(), this.languageService.getCurrentLanguage()));
  readonly inStock = computed(() => (this.item().stock ?? 0) > 0);
  readonly imageSrc = computed(() => toPngDataUrl(this.item().image));
}