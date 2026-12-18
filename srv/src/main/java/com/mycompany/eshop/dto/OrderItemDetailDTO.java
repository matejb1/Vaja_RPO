package com.mycompany.eshop.dto;

public class OrderItemDetailDTO extends OrderItemDTO {
    private String title;
    private byte[] image;

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }
}
