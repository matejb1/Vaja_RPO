import { afterNextRender, Component, ElementRef, inject, signal, viewChild } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import Keycloak from 'keycloak-js';
import { CartResourceService } from '../../api';
import { takeUrlParam } from '../../utils/url-param';
import { CartService } from '../../core/services/cart.service';

@Component({
  imports: [TranslatePipe],
  selector: 'app-logout-dialog',
  styleUrl: './logout-dialog.css',
  templateUrl: './logout-dialog.html',
})
export class LogoutDialog {
  private readonly keycloak: Keycloak = inject(Keycloak);
  private readonly cartResource: CartResourceService = inject(CartResourceService);
  private readonly dialog = viewChild.required<ElementRef<HTMLDialogElement>>('dialog');
  // number of pieces in the cart, decides whether the cart warning is shown
  readonly cartCount = inject(CartService).count;
  // true after the confirmation, so the button cannot be clicked twice
  readonly loggingOut = signal<boolean>(false);

  constructor() {
    // "Log out" on the Keycloak profile page leads here with ?tacek_logout=1
    // reads the parameter and deletes it from the URL so that the dialog is not opened again on page reload
    // ta const is true if the parameter is present, false otherwise
    // if we are logged in, the dialog is opened after the next render (otherwise it would be closed immediately)
    const logoutRequested = takeUrlParam('tacek_logout') !== null;
    if (logoutRequested && this.keycloak.authenticated) {
      afterNextRender(() => this.open());
    }
  }

  open(): void {
    this.dialog().nativeElement.showModal();
  }

  close(): void {
    this.dialog().nativeElement.close();
  }

  // first deletes the cart, then logs out (also when deleting fails)
  // next waits for the cart deletion to finish before logging out, so that the cart is not deleted after logging out
  confirm(): void {
    this.loggingOut.set(true);
    this.cartResource.cancelOrder().subscribe({
      next: () => this.logout(),
      error: () => this.logout(),
    });
  }

  // logs out without Keycloak's confirmation page and returns to the home page
  private logout(): void {
    this.keycloak.logout({ redirectUri: window.location.origin });
  }
}