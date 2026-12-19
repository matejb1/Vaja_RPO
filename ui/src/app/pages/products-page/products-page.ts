import { Component, computed, inject, signal } from '@angular/core';
import { takeUntilDestroyed, toObservable } from '@angular/core/rxjs-interop';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, of, switchMap, tap } from 'rxjs';
import { CategoryDTO, ItemDTO, ItemResourceService } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { StoreService } from '../../core/services/store.service';
import { FilterOption, FilterPills } from '../../shared/filter-pills/filter-pills';
import { ProductCard } from '../../shared/product-card/product-card';

// value is sent to the backend, label is a translation key
const SORT_OPTIONS = [
  { value: '', label: 'products.sortDefault' },
  { value: 'itemPriceVat,asc', label: 'products.sortPriceAsc' },
  { value: 'itemPriceVat,desc', label: 'products.sortPriceDesc' },
  { value: 'title,asc', label: 'products.sortTitleAsc' },
  { value: 'title,desc', label: 'products.sortTitleDesc' },
];

@Component({
  imports: [TranslatePipe, ProductCard, FilterPills],
  selector: 'app-products-page',
  styleUrl: './products-page.css',
  templateUrl: './products-page.html',
})
export class ProductsPage {
  private readonly itemResourceService: ItemResourceService = inject(ItemResourceService);
  private readonly languageService: LanguageService = inject(LanguageService);
  private readonly store: StoreService = inject(StoreService);

  readonly items = signal<ItemDTO[]>([]);
  readonly loading = signal<boolean>(true);
  readonly refreshing = signal<boolean>(false);

  readonly selectedBrands = signal<number[]>([]);
  readonly selectedCategories = signal<number[]>([]);
  readonly hasFilters = computed(() => this.selectedBrands().length > 0 || this.selectedCategories().length > 0);

  readonly brandOptions = computed<FilterOption[]>(() =>
    this.store.brands().map(brand => ({ id: brand.id ?? 0, label: brand.name ?? '' })),
  );

  // items belong only to subcategories, so main categories are left out
  readonly categoryOptions = computed<FilterOption[]>(() =>
    this.store.categories()
      .filter(category => category.parentId != null)
      .map(category => ({ id: category.id ?? 0, label: this.categoryName(category) })),
  );

  readonly sortOptions = SORT_OPTIONS;
  readonly selectedSort = signal<string>('');

  private readonly filters = computed(() => ({
    brandIdIn: this.selectedBrands(),
    categoryIdIn: this.selectedCategories(),
    // id keeps the order stable when two items have the same price
    sort: this.selectedSort() ? [this.selectedSort(), 'id,asc'] : undefined,
  }));

  constructor() {
    // loads items when the page opens and again after every filter change
    toObservable(this.filters)
      .pipe(
        tap(() => this.refreshing.set(true)),
        switchMap(filters => this.itemResourceService.getItems(filters).pipe(catchError(() => of(null)))),
        takeUntilDestroyed(),
      )
      .subscribe(page => {
        this.items.set(page?.content ?? []);
        this.loading.set(false);
        this.refreshing.set(false);
      });
  }

  onSortChange(event: Event): void {
    this.selectedSort.set((event.target as HTMLSelectElement).value);
  }
  
  clearFilters(): void {
    this.selectedBrands.set([]);
    this.selectedCategories.set([]);
  }

  private categoryName(category: CategoryDTO): string {
    switch (this.languageService.getCurrentLanguage()) {
      case 'sl': return category.nameSi ?? '';
      case 'de': return category.nameDe ?? '';
      default: return category.nameEn ?? '';
    }
  }
}