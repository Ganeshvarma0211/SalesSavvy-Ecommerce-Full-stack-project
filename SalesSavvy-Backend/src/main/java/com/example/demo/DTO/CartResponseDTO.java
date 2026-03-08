package com.example.demo.DTO;

import java.math.BigDecimal;

public class CartResponseDTO {

    private int productId;
    private String name;
    private BigDecimal price;  
    private String imageUrl;
    private int quantity;

    public CartResponseDTO() {}

    public CartResponseDTO(int productId, String name, BigDecimal price, String imageUrl, int quantity) {
        this.productId = productId;
        this.name = name;
        this.price = price;
        this.imageUrl = imageUrl;
        this.quantity = quantity;
    }

    // getters & setters
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public BigDecimal getPrice() { return price; }   // ✅ changed
    public void setPrice(BigDecimal price) { this.price = price; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}