package com.mycompany.eshop.dto;

import java.time.Instant;
import java.util.List;

public class OrderDetailDTO extends OrderDTO {
    private Instant createdDate;
    private List<OrderItemDetailDTO> items;

    public Instant getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }

    public List<OrderItemDetailDTO> getItems() {
        return items;
    }

    public void setItems(List<OrderItemDetailDTO> items) {
        this.items = items;
    }
}
