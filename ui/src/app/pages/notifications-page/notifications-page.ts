import { Component, inject } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';

@Component({
  imports: [TranslatePipe],
  selector: 'app-notifications-page',
  styleUrl: './notifications-page.css',
  templateUrl: './notifications-page.html',
})
export class NotificationsPage {
  private route: ActivatedRoute = inject(ActivatedRoute);
  readonly shopId: string | null = this.route.snapshot.paramMap.get('shopId');
}
