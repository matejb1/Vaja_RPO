import { Component, inject, signal } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { OrderDetailDTO, OrderResourceService } from '../../api';
import { LocalizedDatePipe } from '../../utils/pipes/localized-date-pipe';
import { toPngDataUrl } from '../../utils/image-utils';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';

@Component({
  imports: [TranslatePipe, LocalizedDatePipe, LocalizedNumberPipe],
  selector: 'app-orders-page',
  styleUrl: './orders-page.css',
  templateUrl: './orders-page.html',
})
export class OrdersPage {
  private readonly orderResourceService = inject(OrderResourceService);

  // Orders of the logged-in user (one page of results)
  readonly orders = signal<OrderDetailDTO[]>([]);

    // Converts the base64 image from the API into a displayable data URL
  readonly toPngDataUrl = toPngDataUrl;

  constructor() {
    // Load the first page of the user's past orders
    this.orderResourceService
      .getMyOrders({ page: 0, size: 10 })
      .subscribe(page => this.orders.set(page.content ?? []));
  }
}