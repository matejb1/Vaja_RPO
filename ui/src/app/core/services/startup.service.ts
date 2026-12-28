import { inject, Service } from "@angular/core";
import { StoreService } from "./store.service";
import {
  BrandResourceService,
  CategoryResourceService,
  OrderStatusResourceService,
  SessionResourceService,
  SupplierResourceService,
  UserResourceService,
  ShopResourceService,
  CartResourceService
} from "../../api";
import { forkJoin, Observable, of, switchMap, tap } from "rxjs";
import { KeycloakService } from "./keycloak.service";

@Service()
export class StartupService {
  private readonly keycloakService = inject(KeycloakService);
  private readonly store = inject(StoreService);
  private readonly userResource = inject(UserResourceService);
  private readonly orderStatusResource = inject(OrderStatusResourceService);
  private readonly sessionResourceService = inject(SessionResourceService);
  private readonly brandResource = inject(BrandResourceService);
  private readonly categoryResource = inject(CategoryResourceService);
  private readonly supplierResource = inject(SupplierResourceService);
  private readonly shopResource = inject(ShopResourceService);
  private readonly cartResource = inject(CartResourceService);
  init(): Observable<unknown> {
    // najprej en sam klic, ki nastavi cookie session_key, šele nato ostali (vzporedni) klici
    return this.sessionResourceService.initSession().pipe(
      switchMap(() => forkJoin([
        this.keycloakService.keycloak.authenticated ? this.userResource.syncUser().pipe(tap(u => this.store.setUser(u))) : of(null),
        this.orderStatusResource.getAllOrderStatus().pipe(tap(l => this.store.setOrderStatuses(l))),
        this.brandResource.getBrandsCodes().pipe(tap(l => this.store.setBrands(l))),
        this.categoryResource.getAllCategories().pipe(tap(l => this.store.setCategories(l))),
        this.supplierResource.getAllSuppliers().pipe(tap(l => this.store.setSuppliers(l))),
        this.shopResource.getShopCodes().pipe(tap(l => this.store.setShops(l))),
        this.cartResource.getDeliveryPrice().pipe(tap(d => this.store.setDeliveryPrice(d.price ?? 0))),
      ]))
    );
  }

}