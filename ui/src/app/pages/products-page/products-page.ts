import { Component, inject, OnInit, signal } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemDTO, ItemResourceService } from '../../api';
import { ProductCard } from '../../shared/product-card/product-card';

@Component({
  imports: [TranslatePipe, ProductCard],
  selector: 'app-products-page',
  styleUrl: './products-page.css',
  templateUrl: './products-page.html',
})
export class ProductsPage implements OnInit {
  private readonly itemResourceService: ItemResourceService = inject(ItemResourceService);

  readonly items = signal<ItemDTO[]>([]);
  readonly loading = signal<boolean>(true);

  ngOnInit(): void {
    this.itemResourceService.getItems().subscribe({
      next: page => {
        this.items.set(page.content ?? []);
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }
}