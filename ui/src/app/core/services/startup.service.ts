import { inject, Service } from "@angular/core";
import { StoreService } from "./store.service";
import { OrderStatusResourceService, SessionResourceService, UserResourceService } from "../../api";
import { forkJoin, Observable, of, switchMap, tap } from "rxjs";
import { KeycloakService } from "./keycloak.service";

@Service()
export class StartupService {
  private readonly keycloakService = inject(KeycloakService);
  private readonly store = inject(StoreService);
  private readonly userResource = inject(UserResourceService);
  private readonly orderStatusResource = inject(OrderStatusResourceService);
  private readonly sessionResourceService = inject(SessionResourceService);
  init(): Observable<unknown> {
    // najprej en sam klic, ki nastavi cookie session_key, šele nato ostali (vzporedni) klici
    return this.sessionResourceService.initSession().pipe(
      switchMap(() => forkJoin([
        this.keycloakService.keycloak.authenticated ? this.userResource.syncUser().pipe(tap(u => this.store.setUser(u))) : of(null),
        this.orderStatusResource.getAllOrderStatus().pipe(tap(l => this.store.setOrderStatuses(l))),
      ]))
    );
  }

}
