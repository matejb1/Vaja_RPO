import { afterRenderEffect, Component, ElementRef, input, signal, viewChild } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemDTO } from '../../api';
import { ProductCard } from '../product-card/product-card';

// Row of product cards that scrolls left and right with arrows or a finger
@Component({
  selector: 'app-product-carousel',
  imports: [TranslatePipe, ProductCard],
  templateUrl: './product-carousel.html',
  styleUrl: './product-carousel.css',
  host: { '(window:resize)': 'updateArrows()' },
})
export class ProductCarousel {
  readonly heading = input.required<string>();
  readonly items = input.required<ItemDTO[]>();

  readonly atStart = signal<boolean>(true);
  readonly atEnd = signal<boolean>(true);

  private readonly track = viewChild.required<ElementRef<HTMLElement>>('track');

  constructor() {
    // checks the arrows again when the cards are drawn
    afterRenderEffect(() => {
      this.items();
      this.updateArrows();
    });
  }

  updateArrows(): void {
    const { scrollLeft, clientWidth, scrollWidth } = this.track().nativeElement;
    this.atStart.set(scrollLeft <= 1);
    this.atEnd.set(scrollLeft + clientWidth >= scrollWidth - 1);
  }

  // direction: -1 is left, 1 is right
  scroll(direction: -1 | 1): void {
    const track = this.track().nativeElement;
    track.scrollBy({ left: direction * track.clientWidth * 0.8 });
  }
}