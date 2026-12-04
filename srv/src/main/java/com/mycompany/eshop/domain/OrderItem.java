package com.mycompany.eshop.domain;

import jakarta.persistence.*;
import java.io.Serializable;
import java.math.BigDecimal;

@Entity
@Table(name = "[dbo].[ORDER_ITEM]",
    uniqueConstraints = @UniqueConstraint(
    name = "uq_order_item",
    columnNames = {"ID_ORDER", "ID_ITEM"}
    )
)
public class OrderItem extends AbstractAuditingEntity<Long> implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @Column(name = "QUANTITY")
    private int quantity;

    @Column(name = "ITEM_PRICE_VAT")
    private BigDecimal itemPriceVat;

    @Column(name = "ITEM_PRICE_NO_VAT")
    private BigDecimal itemPriceNoVat;

    @Column(name = "VAT")
    private BigDecimal vat;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ID_ORDER")
    private Order order;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ID_ITEM")
    private Item item;

    @Override
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getItemPriceVat() {
        return itemPriceVat;
    }

    public void setItemPriceVat(BigDecimal itemPriceVat) {
        this.itemPriceVat = itemPriceVat;
    }

    public BigDecimal getItemPriceNoVat() {
        return itemPriceNoVat;
    }

    public void setItemPriceNoVat(BigDecimal itemPriceNoVat) {
        this.itemPriceNoVat = itemPriceNoVat;
    }

    public BigDecimal getVat() {
        return vat;
    }

    public void setVat(BigDecimal vat) {
        this.vat = vat;
    }

    public Order getOrder() {
        return order;
    }

    public void setOrder(Order order) {
        this.order = order;
    }

    public Item getItem() {
        return item;
    }

    public void setItem(Item item) {
        this.item = item;
    }
}
