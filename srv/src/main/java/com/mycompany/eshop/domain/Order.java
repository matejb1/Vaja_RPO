package com.mycompany.eshop.domain;

import jakarta.persistence.*;

import java.io.Serializable;
import java.math.BigDecimal;


@Entity
@Table(name = "[dbo].[ORDER]")
public class Order extends AbstractAuditingEntity<Long> implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_STATUS", nullable = false)
    private OrderStatus status;

    @Column(name = "TOTAL_PRICE_VAT")
    private BigDecimal totalPriceVat;

    @Column(name = "VAT")
    private BigDecimal vat;

    @Column(name = "TOTAL_PRICE_NO_VAT")
    private BigDecimal totalPriceNoVat;

    @Column(name = "STREET_NAME", length = 100)
    private String streetName;

    @Column(name = "STREET_NUMBER", length = 10)
    private String streetNumber;

    @Column(name = "POSTAL_CODE", length = 10)
    private String postalCode;

    @Column(name = "CITY", length = 50)
    private String city;

    @Column(name = "FIRST_NAME", length = 50)
    private String firstName;

    @Column(name = "LAST_NAME", length = 50)
    private String lastName;

    @Column(name = "EMAIL", length = 100)
    private String email;

    @Column(name = "IS_CARD")
    private boolean isCard;

    @Column(name = "IS_DELIVERY")
    private boolean delivery;

    @Column(name = "DELIVERY_PRICE")
    private BigDecimal deliveryPrice;

    @ManyToOne(fetch = FetchType.LAZY, targetEntity = User.class)
    @JoinColumn(name = "ID_USER")
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ID_CART")
    private Cart cart;

    @Override
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public OrderStatus getStatus() {
        return status;
    }

    public void setStatus(OrderStatus status) {
        this.status = status;
    }

    public BigDecimal getTotalPriceVat() {
        return totalPriceVat;
    }

    public void setTotalPriceVat(BigDecimal totalPriceVat) {
        this.totalPriceVat = totalPriceVat;
    }

    public BigDecimal getVat() {
        return vat;
    }

    public void setVat(BigDecimal vat) {
        this.vat = vat;
    }

    public BigDecimal getTotalPriceNoVat() {
        return totalPriceNoVat;
    }

    public void setTotalPriceNoVat(BigDecimal totalPriceNoVat) {
        this.totalPriceNoVat = totalPriceNoVat;
    }

    public String getStreetName() {
        return streetName;
    }

    public void setStreetName(String streetName) {
        this.streetName = streetName;
    }

    public String getStreetNumber() {
        return streetNumber;
    }

    public void setStreetNumber(String streetNumber) {
        this.streetNumber = streetNumber;
    }

    public String getPostalCode() {
        return postalCode;
    }

    public void setPostalCode(String postalCode) {
        this.postalCode = postalCode;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public boolean isCard() {
        return isCard;
    }

    public void setCard(boolean card) {
        isCard = card;
    }

    public boolean isDelivery() {
        return delivery;
    }

    public void setDelivery(boolean delivery) {
        this.delivery = delivery;
    }

    public BigDecimal getDeliveryPrice() {
        return deliveryPrice;
    }

    public void setDeliveryPrice(BigDecimal deliveryPrice) {
        this.deliveryPrice = deliveryPrice;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Cart getCart() {
        return cart;
    }

    public void setCart(Cart cart) {
        this.cart = cart;
    }
}
