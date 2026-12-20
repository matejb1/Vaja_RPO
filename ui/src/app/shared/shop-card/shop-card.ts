import { Component, computed, inject, input } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ShopDTO } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { toPngDataUrl } from '../../utils/image-utils';

@Component({
  selector: 'app-shop-card',
  imports: [TranslatePipe],
  templateUrl: './shop-card.html',
  styleUrl: './shop-card.css',
})
export class ShopCard {
  private readonly languageService = inject(LanguageService);

  readonly shop = input.required<ShopDTO>();
  readonly imageSrc = computed(() => toPngDataUrl(this.shop().image));

  // working hours in the currently selected language
  readonly workingHours = computed(() => {
    const shop = this.shop();
    switch (this.languageService.getCurrentLanguage()) {
      case 'sl': return shop.workingHoursSi;
      case 'de': return shop.workingHoursDe;
      default: return shop.workingHoursEn;
    }
  });
}