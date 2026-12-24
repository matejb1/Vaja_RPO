package com.mycompany.eshop.dto.criteria;

import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.BigDecimalFilter;
import tech.jhipster.service.filter.InstantFilter;
import tech.jhipster.service.filter.IntegerFilter;
import tech.jhipster.service.filter.LongFilter;
import tech.jhipster.service.filter.StringFilter;

/**
 * Kriteriji za filtriranje {@link com.mycompany.eshop.domain.Item} entitet.
 * <p>
 * Vsak filter, ki je {@code null}, se ignorira. Spring MVC iz query parametrov
 * nastavi samo podane filtre, npr.:
 * {@code /api/items?title.contains=phone&itemPriceVat.greaterThan=100&brandId.in=1,2&shopId.equals=3}
 */
public class ItemCriteria implements Serializable, Criteria {

    private static final long serialVersionUID = 1L;

    private LongFilter id;
    private StringFilter title;
    private StringFilter shortDescription;
    private IntegerFilter stock;
    private BigDecimalFilter itemPriceNoVat;
    private BigDecimalFilter itemPriceVat;
    private BigDecimalFilter vat;
    private LongFilter brandId;
    private LongFilter categoryId;
    private LongFilter supplierId;
    private LongFilter shopId;
    private InstantFilter createdDate;
    private Boolean distinct;

    public ItemCriteria() {}

    public ItemCriteria(ItemCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.title = other.optionalTitle().map(StringFilter::copy).orElse(null);
        this.shortDescription = other.optionalShortDescription().map(StringFilter::copy).orElse(null);
        this.stock = other.optionalStock().map(IntegerFilter::copy).orElse(null);
        this.itemPriceNoVat = other.optionalItemPriceNoVat().map(BigDecimalFilter::copy).orElse(null);
        this.itemPriceVat = other.optionalItemPriceVat().map(BigDecimalFilter::copy).orElse(null);
        this.vat = other.optionalVat().map(BigDecimalFilter::copy).orElse(null);
        this.brandId = other.optionalBrandId().map(LongFilter::copy).orElse(null);
        this.categoryId = other.optionalCategoryId().map(LongFilter::copy).orElse(null);
        this.supplierId = other.optionalSupplierId().map(LongFilter::copy).orElse(null);
        this.shopId = other.optionalShopId().map(LongFilter::copy).orElse(null);
        this.createdDate = other.optionalCreatedDate().map(InstantFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public ItemCriteria copy() {
        return new ItemCriteria(this);
    }

    // --- id ---
    public LongFilter getId() { return id; }
    public Optional<LongFilter> optionalId() { return Optional.ofNullable(id); }
    public LongFilter id() {
        if (id == null) setId(new LongFilter());
        return id;
    }
    public void setId(LongFilter id) { this.id = id; }

    // --- title ---
    public StringFilter getTitle() { return title; }
    public Optional<StringFilter> optionalTitle() { return Optional.ofNullable(title); }
    public StringFilter title() {
        if (title == null) setTitle(new StringFilter());
        return title;
    }
    public void setTitle(StringFilter title) { this.title = title; }

    // --- shortDescription ---
    public StringFilter getShortDescription() { return shortDescription; }
    public Optional<StringFilter> optionalShortDescription() { return Optional.ofNullable(shortDescription); }
    public StringFilter shortDescription() {
        if (shortDescription == null) setShortDescription(new StringFilter());
        return shortDescription;
    }
    public void setShortDescription(StringFilter shortDescription) { this.shortDescription = shortDescription; }

    // --- stock ---
    public IntegerFilter getStock() { return stock; }
    public Optional<IntegerFilter> optionalStock() { return Optional.ofNullable(stock); }
    public IntegerFilter stock() {
        if (stock == null) setStock(new IntegerFilter());
        return stock;
    }
    public void setStock(IntegerFilter stock) { this.stock = stock; }

    // --- itemPriceNoVat ---
    public BigDecimalFilter getItemPriceNoVat() { return itemPriceNoVat; }
    public Optional<BigDecimalFilter> optionalItemPriceNoVat() { return Optional.ofNullable(itemPriceNoVat); }
    public BigDecimalFilter itemPriceNoVat() {
        if (itemPriceNoVat == null) setItemPriceNoVat(new BigDecimalFilter());
        return itemPriceNoVat;
    }
    public void setItemPriceNoVat(BigDecimalFilter itemPriceNoVat) { this.itemPriceNoVat = itemPriceNoVat; }

    // --- itemPriceVat ---
    public BigDecimalFilter getItemPriceVat() { return itemPriceVat; }
    public Optional<BigDecimalFilter> optionalItemPriceVat() { return Optional.ofNullable(itemPriceVat); }
    public BigDecimalFilter itemPriceVat() {
        if (itemPriceVat == null) setItemPriceVat(new BigDecimalFilter());
        return itemPriceVat;
    }
    public void setItemPriceVat(BigDecimalFilter itemPriceVat) { this.itemPriceVat = itemPriceVat; }

    // --- vat ---
    public BigDecimalFilter getVat() { return vat; }
    public Optional<BigDecimalFilter> optionalVat() { return Optional.ofNullable(vat); }
    public BigDecimalFilter vat() {
        if (vat == null) setVat(new BigDecimalFilter());
        return vat;
    }
    public void setVat(BigDecimalFilter vat) { this.vat = vat; }

    // --- brandId ---
    public LongFilter getBrandId() { return brandId; }
    public Optional<LongFilter> optionalBrandId() { return Optional.ofNullable(brandId); }
    public LongFilter brandId() {
        if (brandId == null) setBrandId(new LongFilter());
        return brandId;
    }
    public void setBrandId(LongFilter brandId) { this.brandId = brandId; }

    // --- categoryId ---
    public LongFilter getCategoryId() { return categoryId; }
    public Optional<LongFilter> optionalCategoryId() { return Optional.ofNullable(categoryId); }
    public LongFilter categoryId() {
        if (categoryId == null) setCategoryId(new LongFilter());
        return categoryId;
    }
    public void setCategoryId(LongFilter categoryId) { this.categoryId = categoryId; }

    // --- supplierId ---
    public LongFilter getSupplierId() { return supplierId; }
    public Optional<LongFilter> optionalSupplierId() { return Optional.ofNullable(supplierId); }
    public LongFilter supplierId() {
        if (supplierId == null) setSupplierId(new LongFilter());
        return supplierId;
    }
    public void setSupplierId(LongFilter supplierId) { this.supplierId = supplierId; }

    // --- shopId ---
    public LongFilter getShopId() { return shopId; }
    public Optional<LongFilter> optionalShopId() { return Optional.ofNullable(shopId); }
    public LongFilter shopId() {
        if (shopId == null) setShopId(new LongFilter());
        return shopId;
    }
    public void setShopId(LongFilter shopId) { this.shopId = shopId; }

    // --- createdDate ---
    public InstantFilter getCreatedDate() { return createdDate; }
    public Optional<InstantFilter> optionalCreatedDate() { return Optional.ofNullable(createdDate); }
    public InstantFilter createdDate() {
        if (createdDate == null) setCreatedDate(new InstantFilter());
        return createdDate;
    }
    public void setCreatedDate(InstantFilter createdDate) { this.createdDate = createdDate; }

    // --- distinct ---
    public Boolean getDistinct() { return distinct; }
    public void setDistinct(Boolean distinct) { this.distinct = distinct; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        ItemCriteria that = (ItemCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(title, that.title) &&
            Objects.equals(shortDescription, that.shortDescription) &&
            Objects.equals(stock, that.stock) &&
            Objects.equals(itemPriceNoVat, that.itemPriceNoVat) &&
            Objects.equals(itemPriceVat, that.itemPriceVat) &&
            Objects.equals(vat, that.vat) &&
            Objects.equals(brandId, that.brandId) &&
            Objects.equals(categoryId, that.categoryId) &&
            Objects.equals(supplierId, that.supplierId) &&
            Objects.equals(shopId, that.shopId) &&
            Objects.equals(createdDate, that.createdDate) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(
            id, title, shortDescription, stock, itemPriceNoVat, itemPriceVat, vat,
            brandId, categoryId, supplierId, shopId, createdDate, distinct
        );
    }

    @Override
    public String toString() {
        return "ItemCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalTitle().map(f -> "title=" + f + ", ").orElse("") +
            optionalShortDescription().map(f -> "shortDescription=" + f + ", ").orElse("") +
            optionalStock().map(f -> "stock=" + f + ", ").orElse("") +
            optionalItemPriceNoVat().map(f -> "itemPriceNoVat=" + f + ", ").orElse("") +
            optionalItemPriceVat().map(f -> "itemPriceVat=" + f + ", ").orElse("") +
            optionalVat().map(f -> "vat=" + f + ", ").orElse("") +
            optionalBrandId().map(f -> "brandId=" + f + ", ").orElse("") +
            optionalCategoryId().map(f -> "categoryId=" + f + ", ").orElse("") +
            optionalSupplierId().map(f -> "supplierId=" + f + ", ").orElse("") +
            optionalShopId().map(f -> "shopId=" + f + ", ").orElse("") +
            optionalCreatedDate().map(f -> "createdDate=" + f + ", ").orElse("") +
            (distinct != null ? "distinct=" + distinct : "") +
            "}";
    }
}
