import { Component, computed, inject, signal, linkedSignal } from '@angular/core';
import { takeUntilDestroyed, toObservable } from '@angular/core/rxjs-interop';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, of, switchMap, tap } from 'rxjs';
import { CategoryDTO, ItemDTO, ItemResourceService } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { StoreService } from '../../core/services/store.service';
import { FilterOption, FilterPills } from '../../shared/filter-pills/filter-pills';
import { ProductCard } from '../../shared/product-card/product-card';
import { Pagination } from '../../shared/pagination/pagination';

// 12 fills whole rows with 2, 3 or 4 columns ne glede na velikost zaslona
const PAGE_SIZE = 12;
// value is sent to the backend, label is a translation key
const SORT_OPTIONS = [
  { value: '', label: 'products.sortDefault' },
  { value: 'itemPriceVat,asc', label: 'products.sortPriceAsc' },
  { value: 'itemPriceVat,desc', label: 'products.sortPriceDesc' },
  { value: 'title,asc', label: 'products.sortTitleAsc' },
  { value: 'title,desc', label: 'products.sortTitleDesc' },
];

@Component({
  imports: [TranslatePipe, ProductCard, FilterPills, Pagination],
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
    // id keeps the order stable, so no item is repeated or skipped between pages
    sort: this.selectedSort() ? [this.selectedSort(), 'id,asc'] : ['id,asc'],
  }));

  readonly totalPages = signal<number>(0);
  // goes back to the first page whenever filters or sorting change
  readonly page = linkedSignal({ source: this.filters, computation: () => 0 });

  private readonly request = computed(() => ({ ...this.filters(), page: this.page(), size: PAGE_SIZE }));

  constructor() {
    // loads items when the page opens and again after every filter, sort or page change
    toObservable(this.request)
      .pipe(
        tap(() => this.refreshing.set(true)),
        switchMap(request => this.itemResourceService.getItems(request).pipe(catchError(() => of(null)))),
        takeUntilDestroyed(),
      )
      .subscribe(result => {
        this.items.set(result?.content ?? []);
        this.totalPages.set(result?.page.totalPages ?? 0);
        this.loading.set(false);
        this.refreshing.set(false);
      });
  }

  onPageChange(page: number): void {
    this.page.set(page);
    window.scrollTo({ top: 0, behavior: 'smooth' });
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