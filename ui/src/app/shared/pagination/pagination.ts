import { Component, computed, input, model } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';

@Component({
  selector: 'app-pagination',
  imports: [TranslatePipe],
  templateUrl: './pagination.html',
  styleUrl: './pagination.css',
})
export class Pagination {
  readonly totalPages = input.required<number>();
  // page numbers start at 0, same as on the backend
  readonly page = model<number>(0);

  // first, last and the pages around the current one; null is shown as "…"
  readonly pages = computed<(number | null)[]>(() => {
    const last = this.totalPages() - 1;
    const visible = Array.from({ length: this.totalPages() }, (_, index) => index)
      .filter(index => index === 0 || index === last || Math.abs(index - this.page()) <= 1);

    return visible.flatMap((index, i) => i > 0 && index - visible[i - 1] > 1 ? [null, index] : [index]);
  });

  goTo(page: number): void {
    if (page >= 0 && page < this.totalPages() && page !== this.page()) {
      this.page.set(page);
    }
  }
}