package com.mycompany.eshop.dto;

/**
 * Podrobnosti artikla (za details page): vsi podatki itema + logo branda.
 */
public class ItemDetailDTO extends ItemDTO {
    private byte[] brandLogo;

    public byte[] getBrandLogo() {
        return brandLogo;
    }

    public void setBrandLogo(byte[] brandLogo) {
        this.brandLogo = brandLogo;
    }
}
