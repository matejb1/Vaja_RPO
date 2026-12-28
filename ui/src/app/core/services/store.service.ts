import { Service, signal } from "@angular/core";
import { BrandCodeDTO, CategoryDTO, OrderStatusDTO, SupplierDTO, UserDetailsDTO, ShopCodeDTO } from "../../api";

@Service()
export class StoreService {
    private readonly _user = signal<UserDetailsDTO | null>(null);
    private readonly _orderStatuses = signal<OrderStatusDTO[]>([]);
    private readonly _brands = signal<BrandCodeDTO[]>([]);
    private readonly _categories = signal<CategoryDTO[]>([]);
    private readonly _suppliers = signal<SupplierDTO[]>([]);
    private readonly _shops = signal<ShopCodeDTO[]>([]);
    private readonly _deliveryPrice = signal<number>(0);   

    get user() {
        return this._user.asReadonly();
    }
    get orderStatuses() {
        return this._orderStatuses.asReadonly();
    }
    get brands() {
        return this._brands.asReadonly();
    }
    get categories() {
        return this._categories.asReadonly();
    }
    get suppliers() {
        return this._suppliers.asReadonly();
    }
    get shops() {
        return this._shops.asReadonly();
    }
    get deliveryPrice() {
        return this._deliveryPrice.asReadonly();
    }
    setUser(user: UserDetailsDTO) {
        this._user.set(user);
    }
    setOrderStatuses(list: OrderStatusDTO[]) {
        this._orderStatuses.set(list);
    }
    setBrands(list: BrandCodeDTO[]) {
        this._brands.set(list);
    }
    setCategories(list: CategoryDTO[]) {
        this._categories.set(list);
    }
    setSuppliers(list: SupplierDTO[]) {
        this._suppliers.set(list);
    }
    setShops(list: ShopCodeDTO[]) {
        this._shops.set(list);
    }
    setDeliveryPrice(price: number) {
        this._deliveryPrice.set(price);
    }
}