package com.mycompany.eshop.dto;

import java.math.BigDecimal;

public class ItemDTO {
    private Long id;
    private String title;
    private String shortDescriptionSl;

    private String shortDescriptionEn;

    private String shortDescriptionDe;
    private int stock;
    private BigDecimal itemPriceNoVat;
    private BigDecimal itemPriceVat;
    private BigDecimal vat;
    private byte[] image;
    private Long brandId;
    private Long categoryId;
    private Long supplierId;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getShortDescriptionSl() {
        return shortDescriptionSl;
    }

    public void setShortDescriptionSl(String shortDescriptionSl) {
        this.shortDescriptionSl = shortDescriptionSl;
    }

    public String getShortDescriptionEn() {
        return shortDescriptionEn;
    }

    public void setShortDescriptionEn(String shortDescriptionEn) {
        this.shortDescriptionEn = shortDescriptionEn;
    }

    public String getShortDescriptionDe() {
        return shortDescriptionDe;
    }

    public void setShortDescriptionDe(String shortDescriptionDe) {
        this.shortDescriptionDe = shortDescriptionDe;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public BigDecimal getItemPriceNoVat() {
        return itemPriceNoVat;
    }

    public void setItemPriceNoVat(BigDecimal itemPriceNoVat) {
        this.itemPriceNoVat = itemPriceNoVat;
    }

    public BigDecimal getItemPriceVat() {
        return itemPriceVat;
    }

    public void setItemPriceVat(BigDecimal itemPriceVat) {
        this.itemPriceVat = itemPriceVat;
    }

    public BigDecimal getVat() {
        return vat;
    }

    public void setVat(BigDecimal vat) {
        this.vat = vat;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }

    public Long getBrandId() {
        return brandId;
    }

    public void setBrandId(Long brandId) {
        this.brandId = brandId;
    }

    public Long getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }

    public Long getSupplierId() {
        return supplierId;
    }

    public void setSupplierId(Long supplierId) {
        this.supplierId = supplierId;
    }
}
