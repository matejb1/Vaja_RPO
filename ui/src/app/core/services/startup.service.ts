import { inject, Service } from "@angular/core";
import { StoreService } from "./store.service";
import { OrderStatusResourceService, UserResourceService } from "../../api";
import { forkJoin, Observable, of, tap } from "rxjs";
import { KeycloakService } from "./keycloak.service";

@Service()
export class StartupService {
  private readonly keycloakService = inject(KeycloakService);
  private readonly store = inject(StoreService);
  private readonly userResource = inject(UserResourceService);
  private readonly orderStatusResource = inject(OrderStatusResourceService);

  init(): Observable<unknown> {
    return forkJoin([
      this.keycloakService.keycloak.authenticated ? this.userResource.syncUser().pipe(tap(u => this.store.setUser(u))) : of(null),
      this.orderStatusResource.getAllOrderStatus().pipe(tap(l => this.store.setOrderStatuses(l))),
    ]);
  }
}