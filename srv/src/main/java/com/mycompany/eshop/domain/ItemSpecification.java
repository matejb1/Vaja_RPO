package com.mycompany.eshop.domain;

import jakarta.persistence.*;
import java.io.Serializable;

/**
 * Tehnična specifikacija izdelka (npr. dolžina, teža, energijska vrednost).
 * Ime lastnosti je v treh jezikih, vrednost je ena.
 */
@Entity
@Table(name = "[dbo].[ITEM_SPECIFICATION]")
public class ItemSpecification extends AbstractAuditingEntity<Long> implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ID")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ID_ITEM", nullable = false)
    private Item item;

    @Column(name = "KEY_SL", length = 100, nullable = false)
    private String keySl;

    @Column(name = "KEY_EN", length = 100, nullable = false)
    private String keyEn;

    @Column(name = "KEY_DE", length = 100, nullable = false)
    private String keyDe;

    // VALUE je rezervirana beseda v JPQL/SQL, zato je ime stolpca v oglatih oklepajih
    @Column(name = "[VALUE]", length = 255, nullable = false)
    private String value;

    @Override
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Item getItem() {
        return item;
    }

    public void setItem(Item item) {
        this.item = item;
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
