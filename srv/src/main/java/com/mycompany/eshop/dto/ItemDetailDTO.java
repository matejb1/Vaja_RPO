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
    private String longDescriptionSl;

    private String longDescriptionEn;

    private String longDescriptionDe;
    private List<ItemSpecificationDTO> specifications = new ArrayList<>();
    private String websiteUrl;
    private int warranty;

    public String getLongDescriptionSl() {
        return longDescriptionSl;
    }

    public void setLongDescriptionSl(String longDescriptionSl) {
        this.longDescriptionSl = longDescriptionSl;
    }

    public String getLongDescriptionEn() {
        return longDescriptionEn;
    }

    public void setLongDescriptionEn(String longDescriptionEn) {
        this.longDescriptionEn = longDescriptionEn;
    }

    public String getLongDescriptionDe() {
        return longDescriptionDe;
    }

    public void setLongDescriptionDe(String longDescriptionDe) {
        this.longDescriptionDe = longDescriptionDe;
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
