package com.mycompany.eshop.dto;

import java.math.BigDecimal;

public class ShopDetailsDTO {
    private Long id;
    private String name;
    private String phone;
    private String managerName;
    private String managerEmail;
    private String workingHoursSi;
    private String workingHoursEn;
    private String workingHoursDe;
    private BigDecimal latitude;
    private BigDecimal longitude;
    private byte[] image;
    private Long addressId;
    private String streetName;
    private String streetNumber;
    private String postalCode;
    private String city;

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

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getManagerName() {
        return managerName;
    }

    public void setManagerName(String managerName) {
        this.managerName = managerName;
    }

    public String getManagerEmail() {
        return managerEmail;
    }

    public void setManagerEmail(String managerEmail) {
        this.managerEmail = managerEmail;
    }

    public String getWorkingHoursSi() {
        return workingHoursSi;
    }

    public void setWorkingHoursSi(String workingHoursSi) {
        this.workingHoursSi = workingHoursSi;
    }

    public String getWorkingHoursEn() {
        return workingHoursEn;
    }

    public void setWorkingHoursEn(String workingHoursEn) {
        this.workingHoursEn = workingHoursEn;
    }

    public String getWorkingHoursDe() {
        return workingHoursDe;
    }

    public void setWorkingHoursDe(String workingHoursDe) {
        this.workingHoursDe = workingHoursDe;
    }

    public BigDecimal getLatitude() {
        return latitude;
    }

    public void setLatitude(BigDecimal latitude) {
        this.latitude = latitude;
    }

    public BigDecimal getLongitude() {
        return longitude;
    }

    public void setLongitude(BigDecimal longitude) {
        this.longitude = longitude;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }

    public Long getAddressId() {
        return addressId;
    }

    public void setAddressId(Long addressId) {
        this.addressId = addressId;
    }

    public String getStreetName() { return streetName; }

    public void setStreetName(String streetName) { this.streetName = streetName; }

    public String getStreetNumber() { return streetNumber; }

    public void setStreetNumber(String streetNumber) { this.streetNumber = streetNumber; }

    public String getPostalCode() { return postalCode; }

    public void setPostalCode(String postalCode) { this.postalCode = postalCode; }

    public String getCity() { return city; }

    public void setCity(String city) { this.city = city; }
}
