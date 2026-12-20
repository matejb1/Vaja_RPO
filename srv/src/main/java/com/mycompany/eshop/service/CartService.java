package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.CartItemDetailDTO;
import com.mycompany.eshop.dto.ConfirmOrderDTO;

import java.util.List;

public interface CartService {
    CartItemDetailDTO addToCart(long idItem);
    CartItemDetailDTO increaseQuantity(long idItem);
    CartItemDetailDTO decreaseQuantity(long idItem);
    void removeFromCart(long idItem);
    List<CartItemDetailDTO> getCurrentCartItems();
    void confirmOrder(ConfirmOrderDTO confirmOrderDTO);
    void cancelOrder();
    void removePastCarts();
}
