import { HttpErrorResponse } from '@angular/common/http';
import { computed, inject, Service, signal } from '@angular/core';
import { catchError, concatMap, EMPTY, Observable, Subject, tap } from 'rxjs';
import { CartItemDetailDTO, CartResourceService } from '../../api';
import { RuleViolationExceptionService } from '../errors/rule-violation-exception.service';
import { StoreService } from './store.service';

// A position on the screen
export interface Point {
  x: number;
  y: number;
}

// Keeps the cart for the whole app, so the floating cart and the cart page always show the same data
@Service()
export class CartService {
  private readonly cartResource = inject(CartResourceService);
  private readonly exceptionService = inject(RuleViolationExceptionService);
  private readonly store = inject(StoreService);
  private readonly _items = signal<CartItemDetailDTO[]>([]);
  private readonly _loaded = signal<boolean>(false);

  readonly items = this._items.asReadonly();
  readonly loaded = this._loaded.asReadonly();
  readonly count = computed(() => this.items().reduce((sum, item) => sum + (item.quantity ?? 0), 0));
  readonly totalVat = computed(() => this.items().reduce((sum, item) => sum + (item.totalPriceVat ?? 0), 0));
  // items and delivery together
  readonly totalWithDelivery = computed(() => this.totalVat() + this.store.deliveryPrice());
  readonly totalNoVat = computed(() => this.items().reduce((sum, item) => sum + (item.totalPriceNoVat ?? 0), 0));

  // tells the floating cart that an item was added and from where on the screen
  private readonly _added = new Subject<Point>();
  readonly added = this._added.asObservable();


  // changes run one after another, so quick clicks do not overtake each other
  private readonly changes = new Subject<() => Observable<unknown>>();

  constructor() {
    this.changes
      .pipe(concatMap(change => change().pipe(catchError((error: HttpErrorResponse) => this.handleError(error)))))
      .subscribe();
  }

  load(): void {
    this.changes.next(() => this.fetchItems());
  }

    add(itemId: number, from: Point): void {
        this.changes.next(() => this.cartResource.addToCart({ idItem: itemId }).pipe(tap(item => {
        this.save(item);
        this._added.next(from);
    })));
  }

  increase(itemId: number): void {
    this.changes.next(() => {
      const item = this.find(itemId);
      return item && this.canIncrease(item)
        ? this.cartResource.increaseQuantity({ idItem: itemId }).pipe(tap(changed => this.save(changed)))
        : EMPTY;
    });
  }

  decrease(itemId: number): void {
    this.changes.next(() => {
      const item = this.find(itemId);
      return item && this.canDecrease(item)
        ? this.cartResource.decreaseQuantity({ idItem: itemId }).pipe(tap(changed => this.save(changed)))
        : EMPTY;
    });
  }

  remove(itemId: number): void {
    this.changes.next(() => this.find(itemId)
      ? this.cartResource.removeFromCart({ idItem: itemId })
          .pipe(tap(() => this._items.update(items => items.filter(item => item.itemId !== itemId))))
      : EMPTY);
  }

  canIncrease(item: CartItemDetailDTO): boolean {
    return (item.quantity ?? 0) < (item.stock ?? 0);
  }

  // the last piece is removed with the remove button
  canDecrease(item: CartItemDetailDTO): boolean {
    return (item.quantity ?? 0) > 1;
  }

  private find(itemId: number): CartItemDetailDTO | undefined {
    return this.items().find(item => item.itemId === itemId);
  }

  // replaces the item or adds it to the end, so the order in the list stays the same
  private save(changed: CartItemDetailDTO): void {
    this._items.update(items => items.some(item => item.itemId === changed.itemId)
      ? items.map(item => item.itemId === changed.itemId ? changed : item)
      : [...items, changed]);
  }

  private fetchItems(): Observable<unknown> {
    return this.cartResource.getCartItems().pipe(
      tap(items => {
        this._items.set(items);
        this._loaded.set(true);
      }),
    );
  }

  // the cart may have expired on the server, so it is loaded again after every error
  private handleError(error: HttpErrorResponse): Observable<unknown> {
    // 422 is already shown by the interceptor
    if (error.status !== 422) {
      this.exceptionService.show({ type: 'RULE_VIOLATION' });
    }
    return this.fetchItems().pipe(catchError(() => {
      this._loaded.set(true);
      return EMPTY;
    }));
  }
}