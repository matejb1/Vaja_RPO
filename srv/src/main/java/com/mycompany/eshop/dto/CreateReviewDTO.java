package com.mycompany.eshop.dto;

/**
 * Request za dodajanje ocene. Item se določi iz poti, uporabnik iz prijave.
 */
public class CreateReviewDTO {
    private Integer rating;
    private String description;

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
}
