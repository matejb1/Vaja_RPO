package com.mycompany.eshop.dto;

import java.time.Instant;

/**
 * Javni prikaz ocene artikla. Namenoma ne vsebuje nobenih podatkov o uporabniku
 * (id, username, createdBy ...).
 */
public class ItemReviewDTO {
    private Long id;
    private Integer rating;
    private String description;
    private Instant createdDate;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getRating() {
        return rating;
    }

    public void setRating(Integer rating) {
        this.rating = rating;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Instant getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }
}
