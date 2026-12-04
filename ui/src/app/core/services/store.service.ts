import { Service, signal } from "@angular/core";
import { OrderStatusDTO, UserDTO } from "../../api";

@Service()
export class StoreService {
    private readonly _user = signal<UserDTO | null>(null);
    private readonly _orderStatuses = signal<OrderStatusDTO[]>([]);
    
    get user() { 
        return this._user.asReadonly(); 
    }
    get orderStatuses() { 
        return this._orderStatuses.asReadonly(); 
    }
    setUser(user: UserDTO) { 
        this._user.set(user); 
    }
    setOrderStatuses(list: OrderStatusDTO[]) { 
        this._orderStatuses.set(list); 
    }
}