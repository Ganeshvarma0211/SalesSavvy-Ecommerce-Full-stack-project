package com.example.demo.DTO;

import java.math.BigDecimal;

public class ProductResponseDTO {

    private int productId;
    private String name;
    private BigDecimal price;
    private int stock;
    private String imageUrl;

    public ProductResponseDTO(
            int productId,
            String name,
            BigDecimal price,
            int stock,
            String imageUrl) {

        this.productId = productId;
        this.name = name;
        this.price = price;
        this.stock = stock;
        this.imageUrl = imageUrl;
    }

	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}

	public ProductResponseDTO() {
		super();
		// TODO Auto-generated constructor stub
	}

    
}
