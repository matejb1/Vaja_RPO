import { Component, inject, signal } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { NotificationDTO, ShopResourceService } from '../../api';

@Component({
  imports: [TranslatePipe],
  selector: 'app-notifications-page',
  styleUrl: './notifications-page.css',
  templateUrl: './notifications-page.html',
})
export class NotificationsPage {
  private readonly route = inject(ActivatedRoute);
  private readonly shopResourceService = inject(ShopResourceService);

  readonly shopId = Number(this.route.snapshot.paramMap.get('shopId'));
  readonly notifications = signal<NotificationDTO[]>([]);

  constructor() {
    this.shopResourceService
      .getNotificationsForShop({ shopId: this.shopId })
      .subscribe(page => this.notifications.set(page.content ?? []));
  }
}