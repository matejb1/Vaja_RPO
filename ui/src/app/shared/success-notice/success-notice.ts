import { Component, DestroyRef, inject, signal } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { takePasswordChange } from '../../utils/password-change';

const NOTICE_TIME_MS = 5000;

// Green notice under the header (same place and look as the error banner),
// e.g. "Your password has been changed." after Keycloak's password form
@Component({
  imports: [TranslatePipe],
  selector: 'app-success-notice',
  styleUrl: './success-notice.css',
  templateUrl: './success-notice.html',
})
export class SuccessNotice {
  protected readonly messageKey = signal<string | null>(null);

  constructor() {
    if (takePasswordChange()) {
      this.messageKey.set('successNotice.passwordChanged');
      const timer = setTimeout(() => this.close(), NOTICE_TIME_MS);
      inject(DestroyRef).onDestroy(() => clearTimeout(timer));
    }
  }

  protected close(): void {
    this.messageKey.set(null);
  }
}
