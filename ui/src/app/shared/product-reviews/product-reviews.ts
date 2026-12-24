import { HttpErrorResponse } from '@angular/common/http';
import { Component, computed, inject, input, output, signal } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { form, FormField, required } from '@angular/forms/signals';
import { TranslatePipe } from '@ngx-translate/core';
import { catchError, map, of, switchMap } from 'rxjs';
import { ReviewResourceService } from '../../api';
import { RuleViolationExceptionService } from '../../core/errors/rule-violation-exception.service';
import { KeycloakService } from '../../core/services/keycloak.service';

// the backend returns reviews in pages, so one big page is loaded to get all of them
const MAX_REVIEWS = 1000;

@Component({
  imports: [TranslatePipe, FormField],
  selector: 'app-product-reviews',
  styleUrl: './product-reviews.css',
  templateUrl: './product-reviews.html',
})
export class ProductReviews {
  private readonly reviewResourceService: ReviewResourceService = inject(ReviewResourceService);
  private readonly keycloakService: KeycloakService = inject(KeycloakService);
  private readonly exceptionService: RuleViolationExceptionService = inject(RuleViolationExceptionService);

  readonly itemId = input.required<number>();

  // tells the page that the average rating has changed
  readonly reviewAdded = output<void>();

  // increased after saving, so the reviews are loaded again
  private readonly reloads = signal(0);
  private readonly request = computed(() => ({ itemId: this.itemId(), reload: this.reloads() }));

  // newest first, undefined while loading
  readonly reviews = toSignal(
    toObservable(this.request).pipe(
      switchMap(({ itemId }) => this.reviewResourceService.getReviewsForItem({ itemId, size: MAX_REVIEWS }).pipe(
        map(response => response.content),
        catchError(() => of([])),
      )),
    ),
  );

  // values of the review form, rating is text because <select> always returns text
  readonly newReviewForm = signal({ rating: '', description: '' });

  // rating must be chosen, description is optional
  readonly reviewForm = form(this.newReviewForm, review => {
    required(review.rating);
  });

  // true while the review is being sent, so a double click does not save it twice
  readonly saving = signal(false);

  save(): void {
    if (this.reviewForm().invalid() || this.saving()) {
      return;
    }
    const { rating, description } = this.newReviewForm();
    this.saving.set(true);

    this.reviewResourceService.addReview({
      itemId: this.itemId(),
      createReviewDTO: { rating: Number(rating), description: description.trim() || undefined },
    }).subscribe({
      next: () => {
        this.saving.set(false);
        this.newReviewForm.set({ rating: '', description: '' });
        this.reloads.update(count => count + 1);
        this.reviewAdded.emit();
      },
      error: (error: HttpErrorResponse) => {
        this.saving.set(false);
        // 422 is already shown by the interceptor
        if (error.status !== 422) {
          this.exceptionService.show({ type: 'RULE_VIOLATION' });
        }
      },
    });
  }

  isLoggedIn(): boolean {
    return this.keycloakService.isLoggedIn();
  }
}