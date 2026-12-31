import { Component, computed, inject, signal } from '@angular/core';
import { takeUntilDestroyed, toObservable, toSignal } from '@angular/core/rxjs-interop';
import { ActivatedRoute, Router } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, of, switchMap } from 'rxjs';
import { OrderDetailDTO, OrderResourceService } from '../../api';
import { toPngDataUrl } from '../../utils/image-utils';
import { LocalizedDatePipe } from '../../utils/pipes/localized-date-pipe';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';
import { Pagination } from '../../shared/pagination/pagination';

// Number of orders shown on one page
const PAGE_SIZE = 10;

@Component({
  imports: [TranslatePipe, LocalizedDatePipe, LocalizedNumberPipe, Pagination],
  selector: 'app-orders-page',
  styleUrl: './orders-page.css',
  templateUrl: './orders-page.html',
})
export class OrdersPage {
  private readonly orderResourceService = inject(OrderResourceService);
  private readonly route: ActivatedRoute = inject(ActivatedRoute);
  private readonly router: Router = inject(Router);

  // Orders of the logged-in user (one page of results)
  readonly orders = signal<OrderDetailDTO[]>([]);

  // Converts the base64 image from the API into a displayable data URL
  readonly toPngDataUrl = toPngDataUrl;

  // The current page is kept in the URL, e.g. /orders?page=2
  private readonly urlParams = toSignal(this.route.queryParamMap, {
    initialValue: this.route.snapshot.queryParamMap,
  });

  readonly totalPages = signal<number>(0);

  // The URL starts with page 1, the backend with page 0
  readonly page = computed(() => {
    const page = Number(this.urlParams().get('page'));
    return Number.isInteger(page) && page > 1 ? page - 1 : 0;
  });

  constructor() {
    // Loads orders when the page opens and again after every page change
    toObservable(this.page)
      .pipe(
        switchMap(page =>
          this.orderResourceService
            .getMyOrders({ page, size: PAGE_SIZE })
            .pipe(catchError(() => of(null))),
        ),
        takeUntilDestroyed(),
      )
      .subscribe(result => {
        this.orders.set(result?.content ?? []);
        this.totalPages.set(result?.page?.totalPages ?? 0);
      });
  }

  // Writes the chosen page into the URL (page 1 is not written)
  onPageChange(page: number): void {
    this.router.navigate([], {
      relativeTo: this.route,
      queryParams: { page: page > 0 ? page + 1 : null },
      queryParamsHandling: 'merge',
      replaceUrl: true,
      scroll: 'manual',
    });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }
}