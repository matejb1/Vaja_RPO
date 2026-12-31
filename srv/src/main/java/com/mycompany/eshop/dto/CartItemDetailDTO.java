package com.mycompany.eshop.dto;

import java.math.BigDecimal;

/**
 * Postavka v košarici skupaj s podatki o artiklu (za prikaz košarice).
 */
public class CartItemDetailDTO {
    private Long id;
    private Long itemId;
    private int quantity;
    private BigDecimal itemPriceVat;
    private BigDecimal itemPriceNoVat;
    private BigDecimal vat;
    private BigDecimal totalPriceVat;
    private BigDecimal totalPriceNoVat;
    private String title;
    private String descriptionSl;

    private String descriptionEn;

    private String descriptionDe;
    private byte[] image;
    private int stock;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getItemId() {
        return itemId;
    }

    public void setItemId(Long itemId) {
        this.itemId = itemId;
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

    public BigDecimal getTotalPriceVat() {
        return totalPriceVat;
    }

    public void setTotalPriceVat(BigDecimal totalPriceVat) {
        this.totalPriceVat = totalPriceVat;
    }

    public BigDecimal getTotalPriceNoVat() {
        return totalPriceNoVat;
    }

    public void setTotalPriceNoVat(BigDecimal totalPriceNoVat) {
        this.totalPriceNoVat = totalPriceNoVat;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescriptionSl() {
        return descriptionSl;
    }

    public void setDescriptionSl(String descriptionSl) {
        this.descriptionSl = descriptionSl;
    }

    public String getDescriptionEn() {
        return descriptionEn;
    }

    public void setDescriptionEn(String descriptionEn) {
        this.descriptionEn = descriptionEn;
    }

    public String getDescriptionDe() {
        return descriptionDe;
    }

    public void setDescriptionDe(String descriptionDe) {
        this.descriptionDe = descriptionDe;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }
}
