import { Component, computed, inject, input, output } from '@angular/core';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { ShopDetailsDTO } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { toPngDataUrl } from '../../utils/image-utils';
import { workingHoursIn } from '../../utils/shop-utils';

// Card with a shop's photo, working hours, contacts and a button that shows it on the map
@Component({
  selector: 'app-shop-card',
  imports: [TranslatePipe, RouterLink],
  templateUrl: './shop-card.html',
  styleUrl: './shop-card.css',
})
export class ShopCard {
  private readonly languageService = inject(LanguageService);

  readonly shop = input.required<ShopDetailsDTO>();
  readonly imageSrc = computed(() => toPngDataUrl(this.shop().image));

  // working hours in the currently selected language
  readonly workingHours = computed(() => workingHoursIn(this.shop(), this.languageService.getCurrentLanguage()));

  // phones call the number without spaces
  readonly phoneLink = computed(() => 'tel:' + (this.shop().phone ?? '').replace(/\s/g, ''));

  // the shops page moves its map to this shop
  readonly showOnMap = output<void>();
}