package com.mycompany.eshop.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.HashSet;
import java.util.Set;


@Entity
@Table(name = "[dbo].[ITEM]")
public class Item extends AbstractAuditingEntity<Long> implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @Column(name = "TITLE", length = 150)
    private String title;

    @Column(name = "SHORT_DESCRIPTION", length = 500)
    private String shortDescription;

    @Column(name = "LONG_DESCRIPTION")
    private String longDescription;

    @Column(name = "WEBSITE_URL", length = 500)
    private String websiteUrl;

    @Column(name = "WARRANTY")
    private int warranty;

    @Column(name = "STOCK")
    private int stock;

    @Column(name = "ITEM_PRICE_NO_VAT")
    private BigDecimal itemPriceNoVat;

    @Column(name = "ITEM_PRICE_VAT")
    private BigDecimal itemPriceVat;

    @Column(name = "VAT")
    private BigDecimal vat;

    @Lob
    @Column(name = "IMAGE", columnDefinition = "VARBINARY(MAX)")
    private byte[] image;

    @Column(name = "IS_FAVORITE", nullable = false)
    private boolean favorite = false;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_BRAND")
    private Brand brand;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_CATEGORY")
    private Category category;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_SUPPLIER")
    private Supplier supplier;

    @OneToMany(mappedBy = "item", fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "item" }, allowSetters = true)
    private Set<ShopItem> shopItems = new HashSet<>();

    @OneToMany(mappedBy = "item")
    private Set<Review> reviews = new HashSet<>();

    @OneToMany(mappedBy = "item")
    private Set<ItemSpecification> specifications = new HashSet<>();

    @Override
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

    public String getShortDescription() {
        return shortDescription;
    }

    public void setShortDescription(String shortDescription) {
        this.shortDescription = shortDescription;
    }

    public String getLongDescription() {
        return longDescription;
    }

    public void setLongDescription(String longDescription) {
        this.longDescription = longDescription;
    }

    public String getWebsiteUrl() {
        return websiteUrl;
    }

    public void setWebsiteUrl(String websiteUrl) {
        this.websiteUrl = websiteUrl;
    }

    public int getWarranty() {
        return warranty;
    }

    public void setWarranty(int warranty) {
        this.warranty = warranty;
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

    public byte[] getImage() { return image;}

    public void setImage(byte[] image) { this.image = image; }

    public boolean isFavorite() {
        return favorite;
    }

    public void setFavorite(boolean favorite) {
        this.favorite = favorite;
    }

    public Brand getBrand() {
        return brand;
    }

    public void setBrand(Brand brand) {
        this.brand = brand;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(Category category) {
        this.category = category;
    }

    public Supplier getSupplier() {
        return supplier;
    }

    public void setSupplier(Supplier supplier) {
        this.supplier = supplier;
    }

    public Set<ShopItem> getShopItems() {
        return shopItems;
    }

    public void setShopItems(Set<ShopItem> shopItems) {
        this.shopItems = shopItems;
    }

    public Set<Review> getReviews() {
        return reviews;
    }

    public void setReviews(Set<Review> reviews) {
        this.reviews = reviews;
    }

    public Set<ItemSpecification> getSpecifications() {
        return specifications;
    }

    public void setSpecifications(Set<ItemSpecification> specifications) {
        this.specifications = specifications;
    }
}
