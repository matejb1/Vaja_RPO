package com.mycompany.eshop.dto;

/**
 * Podrobnosti artikla (za details page): vsi podatki itema + logo branda.
 */
public class ItemDetailDTO extends ItemDTO {
    private byte[] brandLogo;
    private Double avgRating;
    private Long idShop;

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
}
