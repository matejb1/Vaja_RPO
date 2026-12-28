package com.mycompany.eshop.dto;

/**
 * Tehnična specifikacija izdelka za prikaz na strani s podrobnostmi.
 */
public class ItemSpecificationDTO {
    private Long id;
    private String keySl;
    private String keyEn;
    private String keyDe;
    private String value;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getKeySl() {
        return keySl;
    }

    public void setKeySl(String keySl) {
        this.keySl = keySl;
    }

    public String getKeyEn() {
        return keyEn;
    }

    public void setKeyEn(String keyEn) {
        this.keyEn = keyEn;
    }

    public String getKeyDe() {
        return keyDe;
    }

    public void setKeyDe(String keyDe) {
        this.keyDe = keyDe;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }
}
