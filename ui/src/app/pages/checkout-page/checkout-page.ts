import { HttpErrorResponse } from '@angular/common/http';
import { Component, computed, ElementRef, inject, signal, viewChild } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { email, form, FormField, maxLength, pattern, required } from '@angular/forms/signals';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, map, of } from 'rxjs';
import { CartResourceService } from '../../api';
import { RuleViolationExceptionService } from '../../core/errors/rule-violation-exception.service';
import { CartService } from '../../core/services/cart.service';
import { KeycloakService } from '../../core/services/keycloak.service';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';

// at least one character that is not a space
const NOT_BLANK = /\S/;

// Order in three steps: address, payment, review
@Component({
  imports: [TranslatePipe, RouterLink, FormField, LocalizedNumberPipe],
  selector: 'app-checkout-page',
  styleUrl: './checkout-page.css',
  templateUrl: './checkout-page.html',
})
export class CheckoutPage {
  private readonly cart: CartService = inject(CartService);
  private readonly cartResource: CartResourceService = inject(CartResourceService);
  private readonly keycloakService: KeycloakService = inject(KeycloakService);
  private readonly exceptionService: RuleViolationExceptionService = inject(RuleViolationExceptionService);
  private readonly dialog = viewChild<ElementRef<HTMLDialogElement>>('dialog');

  readonly items = this.cart.items;
  readonly loaded = this.cart.loaded;
  readonly totalVat = this.cart.totalVat;
  readonly totalNoVat = this.cart.totalNoVat;

  // current step: 1 address, 2 payment, 3 review
  readonly step = signal(1);
  readonly steps = [
    { number: 1, label: 'checkout.stepAddress' },
    { number: 2, label: 'checkout.stepPayment' },
    { number: 3, label: 'checkout.stepReview' },
  ];

  // filled from the profile, empty for guests
  readonly address = signal({
    firstName: this.keycloakService.getClaim('given_name'),
    lastName: this.keycloakService.getClaim('family_name'),
    email: this.keycloakService.getClaim('email'),
    streetName: this.keycloakService.getClaim('streetName'),
    streetNumber: this.keycloakService.getClaim('streetNumber'),
    postalCode: this.keycloakService.getClaim('postalCode'),
    city: this.keycloakService.getClaim('city'),
  });

  // everything is required, the lengths are the same as in the database
  readonly addressForm = form(this.address, address => {
    for (const field of [address.firstName, address.lastName, address.email, address.streetName,
      address.streetNumber, address.postalCode, address.city]) {
      required(field);
      pattern(field, NOT_BLANK);
    }
    email(address.email);
    maxLength(address.firstName, 50);
    maxLength(address.lastName, 50);
    maxLength(address.email, 100);
    maxLength(address.streetName, 100);
    maxLength(address.streetNumber, 10);
    maxLength(address.postalCode, 10);
    maxLength(address.city, 50);
  });

  // fields in the order they are shown, autocomplete lets the browser help guests
  readonly fields = [
    { name: 'firstName', control: this.addressForm.firstName, autocomplete: 'given-name' },
    { name: 'lastName', control: this.addressForm.lastName, autocomplete: 'family-name' },
    { name: 'email', control: this.addressForm.email, autocomplete: 'email' },
    { name: 'streetName', control: this.addressForm.streetName, autocomplete: 'address-line1' },
    { name: 'streetNumber', control: this.addressForm.streetNumber, autocomplete: 'address-line2' },
    { name: 'postalCode', control: this.addressForm.postalCode, autocomplete: 'postal-code' },
    { name: 'city', control: this.addressForm.city, autocomplete: 'address-level2' },
  ];

  // true: card, false: PayPal
  readonly card = signal(true);

  // null when loading fails, undefined while loading
  readonly deliveryPrice = toSignal(this.cartResource.getDeliveryPrice().pipe(
    map(delivery => delivery.price ?? null),
    catchError(() => of(null)),
  ));
  readonly total = computed(() => this.totalVat() + (this.deliveryPrice() ?? 0));

  // true while the order is being sent, so a double click does not send it twice
  readonly sending = signal(false);
  // true after the order was accepted
  readonly ordered = signal(false);

  isLoggedIn(): boolean {
    return this.keycloakService.isLoggedIn();
  }

  back(): void {
    this.goTo(this.step() - 1);
  }

  next(): void {
    if (this.step() === 1 && this.addressForm().invalid()) {
      // shows all errors and moves to the first wrong field
      this.addressForm().markAsTouched();
      this.addressForm().errorSummary()[0]?.fieldTree().focusBoundControl();
      return;
    }
    this.goTo(this.step() + 1);
  }

  openDialog(): void {
    this.dialog()?.nativeElement.showModal();
  }

  closeDialog(): void {
    this.dialog()?.nativeElement.close();
  }

  confirm(): void {
    if (this.sending()) {
      return;
    }
    this.sending.set(true);

    this.cartResource.confirmOrder({
      confirmOrderDTO: { ...this.address(), card: this.card(), delivery: true },
    }).subscribe({
      next: () => {
        this.closeDialog();
        this.ordered.set(true);
        // the server deleted the cart, so it is loaded again and becomes empty
        this.cart.load();
        window.scrollTo({ top: 0 });
      },
      error: (error: HttpErrorResponse) => {
        this.closeDialog();
        this.sending.set(false);
        // 422 is already shown by the interceptor
        if (error.status !== 422) {
          this.exceptionService.show({ type: 'RULE_VIOLATION' });
        }
        // the cart may have expired or the stock has changed
        this.cart.load();
      },
    });
  }

  private goTo(step: number): void {
    this.step.set(step);
    window.scrollTo({ top: 0 });
  }
}