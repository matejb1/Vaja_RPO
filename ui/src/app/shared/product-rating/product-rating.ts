import { Component, input } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { LocalizedNumberPipe } from '../../utils/pipes/localized-number-pipe';

@Component({
  imports: [TranslatePipe, LocalizedNumberPipe],
  selector: 'app-product-rating',
  styleUrl: './product-rating.css',
  templateUrl: './product-rating.html',
})
export class ProductRating {
  // average rating from 0 to 5, empty when the product has no reviews
  readonly rating = input<number | null>();
}