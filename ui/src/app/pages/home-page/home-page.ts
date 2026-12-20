import { Component, computed, inject } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, of } from 'rxjs';
import { ItemResourceService } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { StoreService } from '../../core/services/store.service';
import { ProductCarousel } from '../../shared/product-carousel/product-carousel';
import { getCategoryName } from '../../utils/category-utils';

// icon for each category id, other categories get a paw
const CATEGORY_ICONS: Record<number, string> = {
  3: 'ti-plant-2',
  4: 'ti-cookie',
  5: 'ti-fence',
  6: 'ti-bowl',
  7: 'ti-ball-tennis',
};

@Component({
  imports: [TranslatePipe, RouterLink, ProductCarousel],
  selector: 'app-home-page',
  styleUrl: './home-page.css',
  templateUrl: './home-page.html',
})
export class HomePage {
  private readonly itemResourceService: ItemResourceService = inject(ItemResourceService);
  private readonly languageService: LanguageService = inject(LanguageService);
  private readonly store: StoreService = inject(StoreService);

  readonly user = this.store.user;
  readonly brands = this.store.brands;

  // undefined while loading, empty when loading fails
  readonly favorites = toSignal(this.itemResourceService.getFavoriteItems().pipe(catchError(() => of([]))));

  // items belong only to subcategories, so main categories are left out
  readonly categories = computed(() =>
    this.store.categories()
      .filter(category => category.parentId != null)
      .map(category => ({
        id: category.id ?? 0,
        name: getCategoryName(category, this.languageService.getCurrentLanguage()),
        icon: CATEGORY_ICONS[category.id ?? 0] ?? 'ti-paw',
      })),
  );
}