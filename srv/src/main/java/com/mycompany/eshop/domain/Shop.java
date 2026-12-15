package com.mycompany.eshop.domain;

import jakarta.persistence.*;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Set;

@Entity
@Table(name = "[dbo].[SHOP]")
public class Shop extends AbstractAuditingEntity<Long> implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @Column(name = "NAME", nullable = false, length = 100)
    private String name;

    @Column(name = "PHONE", nullable = false, length = 30)
    private String phone;

    @Column(name = "MANAGER_NAME", length = 100)
    private String managerName;

    @Column(name = "MANAGER_EMAIL", length = 100)
    private String managerEmail;

    @Column(name = "WORKING_HOURS_SI", nullable = false, length = 500)
    private String workingHoursSi;

    @Column(name = "WORKING_HOURS_EN", nullable = false, length = 500)
    private String workingHoursEn;

    @Column(name = "WORKING_HOURS_DE", nullable = false, length = 500)
    private String workingHoursDe;

    @Column(name = "LATITUDE", nullable = false, precision = 8, scale = 6)
    private BigDecimal latitude;

    @Column(name = "LONGITUDE", nullable = false, precision = 9, scale = 6)
    private BigDecimal longitude;

    @Lob
    @Column(name = "IMAGE", columnDefinition = "VARBINARY(MAX)")
    private byte[] image;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_ADDRESS")
    private Address address;

    @OneToMany(mappedBy = "shop")
    private Set<ShopItem> shopItems;

    @OneToMany(mappedBy = "shop")
    private Set<Notification> shopNotifications;

    @Override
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

    public Address getAddress() {
        return address;
    }

    public void setAddress(Address address) {
        this.address = address;
    }

    public Set<ShopItem> getShopItems() {
        return shopItems;
    }

    public void setShopItems(Set<ShopItem> shopItems) {
        this.shopItems = shopItems;
    }

    public Set<Notification> getShopNotifications() {
        return shopNotifications;
    }

    public void setShopNotifications(Set<Notification> shopNotifications) {
        this.shopNotifications = shopNotifications;
    }
}
