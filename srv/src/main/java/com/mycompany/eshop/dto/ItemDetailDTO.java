package com.mycompany.eshop.dto;

import java.util.ArrayList;
import java.util.List;

/**
 * Podrobnosti artikla (za details page): vsi podatki itema + dolg opis, logo branda in specifikacije.
 */
public class ItemDetailDTO extends ItemDTO {
    private byte[] brandLogo;
    private Double avgRating;
    private Long idShop;
    private String longDescription;
    private List<ItemSpecificationDTO> specifications = new ArrayList<>();
    private String websiteUrl;
    private int warranty;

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

    public Long getIdShop() {
        return idShop;
    }

    public void setIdShop(Long idShop) {
        this.idShop = idShop;
    }

    public Double getAvgRating() {
        return avgRating;
    }

    public void setAvgRating(Double avgRating) {
        this.avgRating = avgRating;
    }

    public byte[] getBrandLogo() {
        return brandLogo;
    }

    public void setBrandLogo(byte[] brandLogo) {
        this.brandLogo = brandLogo;
    }

    public List<ItemSpecificationDTO> getSpecifications() {
        return specifications;
    }

    public void setSpecifications(List<ItemSpecificationDTO> specifications) {
        this.specifications = specifications;
    }
}
