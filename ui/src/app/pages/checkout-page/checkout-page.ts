import { Component, ElementRef, inject, signal, viewChild } from '@angular/core';
import { email, form, FormField, maxLength, pattern, required } from '@angular/forms/signals';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { CartResourceService } from '../../api';
import { CartService } from '../../core/services/cart.service';
import { StoreService } from '../../core/services/store.service';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';

// at least one character that is not a space
const NOT_BLANK = /\S/;

// steps of the order
const STEP = { ADDRESS: 1, PAYMENT: 2, REVIEW: 3 } as const;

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
  private readonly store: StoreService = inject(StoreService);
  private readonly dialog = viewChild<ElementRef<HTMLDialogElement>>('dialog');

  readonly items = this.cart.items;
  readonly loaded = this.cart.loaded;
  readonly totalVat = this.cart.totalVat;
  readonly totalNoVat = this.cart.totalNoVat;
  readonly total = this.cart.totalWithDelivery;
  readonly deliveryPrice = this.store.deliveryPrice;
  // null for guests
  readonly user = this.store.user;

  // so the template can use the constants too
  readonly STEP = STEP;
  readonly step = signal<number>(STEP.ADDRESS);
  readonly steps = [
    { number: STEP.ADDRESS, label: 'checkout.stepAddress' },
    { number: STEP.PAYMENT, label: 'checkout.stepPayment' },
    { number: STEP.REVIEW, label: 'checkout.stepReview' },
  ];

  // filled from the profile, empty for guests
  readonly address = signal({
    firstName: this.user()?.firstName ?? '',
    lastName: this.user()?.lastName ?? '',
    email: this.user()?.email ?? '',
    streetName: this.user()?.streetName ?? '',
    streetNumber: this.user()?.streetNumber ?? '',
    postalCode: this.user()?.postalCode ?? '',
    city: this.user()?.city ?? '',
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

  // true: card, false: cash on delivery
  readonly card = signal(true);

  // true while the order is being sent, so a double click does not send it twice
  readonly sending = signal(false);
  // true after the order was accepted
  readonly ordered = signal(false);

  back(): void {
    this.goTo(this.step() - 1);
  }

  next(): void {
    if (this.step() === STEP.ADDRESS && this.addressForm().invalid()) {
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
      error: () => {
        this.closeDialog();
        this.sending.set(false);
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