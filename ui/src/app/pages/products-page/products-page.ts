import { Component, computed, inject, signal } from '@angular/core';
import { takeUntilDestroyed, toObservable, toSignal } from '@angular/core/rxjs-interop';
import { ActivatedRoute, Params, Router } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, debounceTime, of, Subject, switchMap, tap } from 'rxjs';
import { ItemDTO, ItemResourceService } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { StoreService } from '../../core/services/store.service';
import { FilterOption, FilterPills } from '../../shared/filter-pills/filter-pills';
import { ProductCard } from '../../shared/product-card/product-card';
import { Pagination } from '../../shared/pagination/pagination';
import { getCategoryName } from '../../utils/category-utils';

// 12 fills whole rows with 2, 3 or 4 columns on every screen size
const PAGE_SIZE = 12;
// waits until the user stops typing, so not every letter is sent to the backend
const SEARCH_DELAY_MS = 300;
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
  private readonly route: ActivatedRoute = inject(ActivatedRoute);
  private readonly router: Router = inject(Router);

  readonly items = signal<ItemDTO[]>([]);
  readonly loading = signal<boolean>(true);
  readonly refreshing = signal<boolean>(false);
  // fold and unfold menu for filters
  readonly filtersOpen = signal<boolean>(false);

  // filters, sorting and page are kept in the URL, e.g. /products?brand=1&category=3&sort=title,asc&page=2
  private readonly urlParams = toSignal(this.route.queryParamMap, { initialValue: this.route.snapshot.queryParamMap });

  // ?search=text shows only items with this text in the title
  readonly search = computed(() => this.urlParams().get('search') ?? '');
  private readonly searchChanges = new Subject<string>();

  readonly selectedBrands = computed(() => this.idsFromUrl('brand'));
  readonly selectedCategories = computed(() => this.idsFromUrl('category'));
  // ?inStock=true shows only items that are in stock
  readonly onlyInStock = computed(() => this.urlParams().get('inStock') === 'true');
  readonly selectedSuppliers = computed(() => this.idsFromUrl('supplier'));
  readonly selectedShops = computed(() => this.idsFromUrl('shop'));
  // the in-stock filter is a single pill, its id is always 1
  readonly selectedInStock = computed(() => (this.onlyInStock() ? [1] : []));
  // number of selected pills, the search is not counted because it is always visible
  readonly activeFilterCount = computed(() =>
    this.selectedBrands().length + this.selectedCategories().length + this.selectedSuppliers().length +
    this.selectedShops().length + this.selectedInStock().length,
  );
  readonly hasFilters = computed(() => this.activeFilterCount() > 0 || this.search() !== '');
  readonly brandOptions = computed<FilterOption[]>(() =>
    this.store.brands().map(brand => ({ id: brand.id ?? 0, label: brand.name ?? '' })),
  );

  readonly supplierOptions = computed<FilterOption[]>(() =>
    this.store.suppliers().map(supplier => ({ id: supplier.id ?? 0, label: supplier.name ?? '' })),
  );

  readonly shopOptions = computed<FilterOption[]>(() =>
    this.store.shops().map(shop => ({ id: shop.id ?? 0, label: shop.name ?? '' })),
  );

  // items belong only to subcategories, so main categories are left out
  readonly categoryOptions = computed<FilterOption[]>(() =>
    this.store.categories()
      .filter(category => category.parentId != null)
      .map(category => ({ id: category.id ?? 0, label: getCategoryName(category, this.languageService.getCurrentLanguage()) })),
  );

  readonly sortOptions = SORT_OPTIONS;
  readonly selectedSort = computed(() => {
    const sort = this.urlParams().get('sort') ?? '';
    return SORT_OPTIONS.some(option => option.value === sort) ? sort : '';
  });

  private readonly filters = computed(() => ({
    titleContains: this.search().trim() || undefined, // empty search is not sent
    brandIdIn: this.selectedBrands(),
    categoryIdIn: this.selectedCategories(),
    stockGreaterThan: this.onlyInStock() ? 0 : undefined,
    supplierIdIn: this.selectedSuppliers(),
    shopIdIn: this.selectedShops(),
    // id keeps the order stable, so no item is repeated or skipped between pages
    sort: this.selectedSort() ? [this.selectedSort(), 'id,asc'] : ['id,asc'],
  }));

  readonly totalPages = signal<number>(0);
  // the URL starts with page 1, the backend with page 0
  readonly page = computed(() => {
    const page = Number(this.urlParams().get('page'));
    return Number.isInteger(page) && page > 1 ? page - 1 : 0;
  });

  private readonly request = computed(() => ({ ...this.filters(), page: this.page(), size: PAGE_SIZE }));

  constructor() {
    // puts the search text in the URL
    this.searchChanges
      .pipe(debounceTime(SEARCH_DELAY_MS), takeUntilDestroyed())
      .subscribe(search => this.updateUrl({ search: search || null, page: null }));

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

  private idsFromUrl(name: string): number[] {
    return this.urlParams().getAll(name).map(Number).filter(id => Number.isInteger(id) && id > 0);
  }

  // changes only the given values in the URL, null removes a value
  private updateUrl(queryParams: Params): void {
    this.router.navigate([], {
      relativeTo: this.route,
      queryParams,
      queryParamsHandling: 'merge',
      replaceUrl: true,
      scroll: 'manual',
    });
  }

  // called after every typed letter
  onSearchChange(event: Event): void {
    this.searchChanges.next((event.target as HTMLInputElement).value);
  }

  // a new filter or sorting always starts on the first page
  onBrandsChange(brand: number[]): void {
    this.updateUrl({ brand, page: null });
  }

  onCategoriesChange(category: number[]): void {
    this.updateUrl({ category, page: null });
  }

  onSuppliersChange(supplier: number[]): void {
    this.updateUrl({ supplier, page: null });
  }

  onShopsChange(shop: number[]): void {
    this.updateUrl({ shop, page: null });
  }

  onPageChange(page: number): void {
    this.updateUrl({ page: page > 0 ? page + 1 : null });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  onSortChange(event: Event): void {
    this.updateUrl({ sort: (event.target as HTMLSelectElement).value || null, page: null });
  }

  onInStockChange(selected: number[]): void {
    this.updateUrl({ inStock: selected.length > 0 ? 'true' : null, page: null });
  }

  toggleFilters(): void {
    this.filtersOpen.update(open => !open);
  }

  clearFilters(): void {
    this.updateUrl({ brand: null, category: null, page: null, inStock: null, supplier: null, shop: null, search: null });
  }
}