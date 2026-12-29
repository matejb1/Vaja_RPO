package com.mycompany.eshop.exception;

public enum BusinessErrorCode {
    USERNAME_REQUIRED(1, "Username is required."),
    USERNAME_CANNOT_BE_EMPTY(2, "Username cannot be empty."),
    USER_NOT_EXISTS(3, "User with username {0} doesn't exists."),

    SHOP_NOT_EXISTS(4, "Shop with id {0} doesn't exist."),

    ITEM_NOT_EXISTS(5, "Item with id {0} doesn't exists."),
    ITEM_OUT_OF_STOCK(6, "{0} is out of stock."),
    CART_NOT_EXISTS(7, "Cart doesn't exist."),
    CART_ITEM_NOT_EXISTS(8, "Item with id {0} is not in cart."),
    CART_CANNOT_BE_EMPTY(9, "Cart cannot be empty."),

    ORDER_STATUS_NOT_EXISTS(10, "Order status {0} doesn't exist."),
    INVALID_RATING(11, "Rating {0} is invalid. Rating must be between 0 and 5."),

    PRODUCT_NOT_AVAILABLE(1001, "Product {0} is not available in warehouse {1}"),
    PRODUCT_ALREADY_EXISTS(1002,"Product {0} already exists"),
    PRODUCT_NOT_EXISTS(1003,"This product does not exists.");

    private final int code;
    private final String message;

    BusinessErrorCode(int code, String message) {
        this.code = code;
        this.message = message;
    }

    public int getCode() {
        return code;
    }

    public String getMessage() {
        return message;
    }

}
