import { Component, computed, inject, signal, DestroyRef } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { ActivatedRoute, RouterLink, UrlTree, Router } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemDetailDTO, ItemResourceService } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { StoreService } from '../../core/services/store.service';
import { AddToCartButton } from '../../shared/add-to-cart-button/add-to-cart-button';
import { getCategoryName } from '../../utils/category-utils';
import { getLongDescription, getShortDescription } from '../../utils/item-utils';
import { toPngDataUrl } from '../../utils/image-utils';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { ProductRating } from '../../shared/product-rating/product-rating';
import { ProductReviews } from '../../shared/product-reviews/product-reviews';
import { ProductSpecifications } from '../../shared/product-specifications/product-specifications';

@Component({
  imports: [TranslatePipe, RouterLink, LocalizedNumberPipe, AddToCartButton, ProductRating, ProductReviews, ProductSpecifications],  
  selector: 'app-product-details-page',
  styleUrl: './product-details-page.css',
  templateUrl: './product-details-page.html',
})
export class ProductDetailsPage {
  private readonly route: ActivatedRoute = inject(ActivatedRoute);
  private readonly itemResourceService: ItemResourceService = inject(ItemResourceService);
  private readonly languageService: LanguageService = inject(LanguageService);
  private readonly store: StoreService = inject(StoreService);
  private readonly destroyRef: DestroyRef = inject(DestroyRef);

  // back to the product list with the same filters, sorting and page
  readonly backUrl: UrlTree = this.getBackUrl(inject(Router));

  readonly item = signal<ItemDetailDTO | null>(null);
  readonly loading = signal<boolean>(true);

  readonly inStock = computed(() => (this.item()?.stock ?? 0) > 0);
  readonly imageSrc = computed(() => toPngDataUrl(this.item()?.image));
  readonly brandLogoSrc = computed(() => toPngDataUrl(this.item()?.brandLogo));

  // descriptions in the current language, they change together with the selected language
  readonly shortDescription = computed(() => {
    const item = this.item();
    return item ? getShortDescription(item, this.languageService.getCurrentLanguage()) : '';
  });
  readonly longDescription = computed(() => {
    const item = this.item();
    return item ? getLongDescription(item, this.languageService.getCurrentLanguage()) : '';
  });

  // names come from the store, the item has only their ids
  readonly brandName = computed(() => this.store.brands().find(brand => brand.id === this.item()?.brandId)?.name ?? '');
  readonly supplierName = computed(() => this.store.suppliers().find(supplier => supplier.id === this.item()?.supplierId)?.name ?? '');
  readonly shopName = computed(() => this.store.shops().find(shop => shop.id === this.item()?.idShop)?.name ?? '');
  readonly categoryName = computed(() => {
    const category = this.store.categories().find(c => c.id === this.item()?.categoryId);
    return category ? getCategoryName(category, this.languageService.getCurrentLanguage()) : '';
  });

  constructor() {
    this.loadItem();
  }

  // called again after a new review, because the average rating changes
  loadItem(): void {
    const id = Number(this.route.snapshot.paramMap.get('itemId'));

    this.itemResourceService.getItem({ id })
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: item => {
          this.item.set(item);
          this.loading.set(false);
        },
        error: () => this.loading.set(false),
      });
  }
  
  private getBackUrl(router: Router): UrlTree {
    const previousUrl = router.currentNavigation()?.previousNavigation?.finalUrl;
    const cameFromProducts = previousUrl?.toString().split('?')[0] === '/products';
    return previousUrl && cameFromProducts ? previousUrl : router.createUrlTree(['/products']);
  }
}