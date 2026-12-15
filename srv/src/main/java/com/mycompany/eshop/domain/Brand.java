package com.mycompany.eshop.domain;

import jakarta.persistence.*;

import java.io.Serializable;

@Entity
@Table(name = "[dbo].[BRAND]")
public class Brand extends AbstractAuditingEntity<Long> implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @Column(name = "NAME")
    private String name;

    @Lob
    @Column(name = "LOGO", columnDefinition = "VARBINARY(MAX)")
    private byte[] logo;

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

    public byte[] getLogo() { return logo; }

    public void setLogo(byte[] logo) { this.logo = logo; }
}
