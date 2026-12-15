package com.mycompany.eshop.dto;

public class BrandDTO {
    private Long id;
    private String name;
    private byte[] logo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public byte[] getLogo() { return logo; }

    public void setLogo(byte[] logo) { this.logo = logo; }
}
