import { Component, inject, signal } from '@angular/core';
import { RouterLink } from '@angular/router';
import { TranslatePipe } from '@ngx-translate/core';
import { ShopDetailsDTO, ShopResourceService } from '../../api';
import { ShopCard } from '../../shared/shop-card/shop-card';
import { ShopsMap } from '../../shared/shops-map/shops-map';

@Component({
  imports: [RouterLink, TranslatePipe, ShopCard, ShopsMap],
  selector: 'app-shops-page',
  styleUrl: './shops-page.css',
  templateUrl: './shops-page.html',
})
export class ShopsPage {
  private readonly shopResourceService = inject(ShopResourceService);

  readonly shops = signal<ShopDetailsDTO[]>([]);

  constructor() {
    this.shopResourceService.getAllShops().subscribe(shops => this.shops.set(shops));
  }
}
