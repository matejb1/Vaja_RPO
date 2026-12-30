import { Component, inject, signal } from '@angular/core';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { NotificationDTO, ShopResourceService, ShopCodeDTO } from '../../api';
import { LocalizedDatePipe } from '../../utils/pipes/localized-date-pipe';


@Component({
  imports: [TranslatePipe, RouterLink, LocalizedDatePipe],
  selector: 'app-notifications-page',
  styleUrl: './notifications-page.css',
  templateUrl: './notifications-page.html',
})
export class NotificationsPage {
  private readonly route = inject(ActivatedRoute);
  private readonly shopResourceService = inject(ShopResourceService);

  readonly shopId = Number(this.route.snapshot.paramMap.get('shopId'));
  readonly notifications = signal<NotificationDTO[]>([]);

  // Name of the shop these notifications belong to (shown under the title)
  readonly shopName = signal<string>('');

  constructor() {
    this.shopResourceService
      .getNotificationsForShop({ shopId: this.shopId })
      .subscribe(page => this.notifications.set(page.content ?? []));

          // Load shop codes and pick the name of the current shop
    this.shopResourceService
      .getShopCodes()
      .subscribe((shops: ShopCodeDTO[]) =>
        this.shopName.set(shops.find(s => s.id === this.shopId)?.name ?? ''));
  }
}