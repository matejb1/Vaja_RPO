package com.mycompany.eshop.dto;

public class ShopCodeDTO {
    private final Long id;
    private final String name;
    private final String streetName;
    private final String streetNumber;
    private final String postalCode;
    private final String city;

    public ShopCodeDTO(Long id, String name, String streetName, String streetNumber, String postalCode, String city) {
        this.id = id;
        this.name = name;
        this.streetName = streetName;
        this.streetNumber = streetNumber;
        this.postalCode = postalCode;
        this.city = city;
    }

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getStreetName() {
        return streetName;
    }

    public String getStreetNumber() {
        return streetNumber;
    }

    public String getPostalCode() {
        return postalCode;
    }

    public String getCity() {
        return city;
    }
}
