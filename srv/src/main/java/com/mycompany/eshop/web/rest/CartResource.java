package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.CartItemDetailDTO;
import com.mycompany.eshop.dto.ConfirmOrderDTO;
import com.mycompany.eshop.dto.DeliveryPriceDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.CartService;
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import java.util.List;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@PublicEndpoint
@RestController
@RequestMapping("/api/cart")
public class CartResource {

    private final CartService cartService;

    CartResource(CartService cartService) {
        this.cartService = cartService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get items in current cart", content = {
        @Content(array = @ArraySchema(schema = @Schema(implementation = CartItemDetailDTO.class)),
            mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<CartItemDetailDTO>> getCartItems() {
        return ResponseEntity.ok(cartService.getCurrentCartItems());
    }

    @PostMapping(value = "/items/{idItem}", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Add item to cart (or increase quantity if already in cart)")
    public ResponseEntity<CartItemDetailDTO> addToCart(@PathVariable("idItem") long idItem) {
        return ResponseEntity.ok(cartService.addToCart(idItem));
    }

    @PutMapping(value = "/items/{idItem}/increase", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Increase quantity of item in cart")
    public ResponseEntity<CartItemDetailDTO> increaseQuantity(@PathVariable("idItem") long idItem) {
        return ResponseEntity.ok(cartService.increaseQuantity(idItem));
    }

    @PutMapping(value = "/items/{idItem}/decrease", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Decrease quantity of item in cart")
    @ApiResponse(responseCode = "204", description = "Item was removed from cart")
    public ResponseEntity<CartItemDetailDTO> decreaseQuantity(@PathVariable("idItem") long idItem) {
        CartItemDetailDTO result = cartService.decreaseQuantity(idItem);
        return result == null ? ResponseEntity.noContent().build() : ResponseEntity.ok(result);
    }

    @DeleteMapping("/items/{idItem}")
    @ApiResponse(responseCode = "204", description = "Remove item from cart (cart is deleted if it was the last item)")
    public ResponseEntity<Void> removeFromCart(@PathVariable("idItem") long idItem) {
        cartService.removeFromCart(idItem);
        return ResponseEntity.noContent().build();
    }

    @GetMapping(value = "/delivery-price", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Delivery price that is added to the order when delivery is selected")
    public ResponseEntity<DeliveryPriceDTO> getDeliveryPrice() {
        return ResponseEntity.ok(new DeliveryPriceDTO(cartService.getDeliveryPrice()));
    }

    @PostMapping(value = "/confirm", consumes = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "204", description = "Confirm order from current cart")
    public ResponseEntity<Void> confirmOrder(@RequestBody ConfirmOrderDTO confirmOrderDTO) {
        cartService.confirmOrder(confirmOrderDTO);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping
    @ApiResponse(responseCode = "204", description = "Empty current cart")
    public ResponseEntity<Void> cancelOrder() {
        cartService.cancelOrder();
        return ResponseEntity.noContent().build();
    }
}
