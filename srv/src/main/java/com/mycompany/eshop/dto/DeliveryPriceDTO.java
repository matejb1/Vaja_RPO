package com.mycompany.eshop.dto;

import java.math.BigDecimal;

/**
 * Cena dostave (EUR), ki se prišteje naročilu, če je izbrana dostava.
 */
public class DeliveryPriceDTO {
    private BigDecimal price;

    public DeliveryPriceDTO() {
    }

    public DeliveryPriceDTO(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }
}
