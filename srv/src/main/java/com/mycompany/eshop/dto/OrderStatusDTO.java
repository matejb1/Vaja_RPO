package com.mycompany.eshop.dto;

public class OrderStatusDTO {
    private Long id;
    private String code;
    private String nameEn;
    private String nameSl;
    private String nameDe;
    private String htmlColorCode;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getNameEn() {
        return nameEn;
    }

    public void setNameEn(String nameEn) {
        this.nameEn = nameEn;
    }

    public String getNameSl() {
        return nameSl;
    }

    public void setNameSl(String nameSl) {
        this.nameSl = nameSl;
    }

    public String getNameDe() {
        return nameDe;
    }

    public void setNameDe(String nameDe) {
        this.nameDe = nameDe;
    }

    public String getHtmlColorCode() {
        return htmlColorCode;
    }

    public void setHtmlColorCode(String htmlColorCode) {
        this.htmlColorCode = htmlColorCode;
    }
}
