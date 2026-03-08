package com.example.demo.Entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "wishlist")
public class wishlist {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private int id;
	
	@ManyToOne
	@JoinColumn(name="user_id" ,nullable=false)
	private users user;
	
	@ManyToOne
	@JoinColumn(name="product_id" ,nullable=false)
	private Product product;
	
	@Column(name = "created_at", insertable = false, updatable = false)
    private LocalDateTime createdAt;

	public wishlist(int id, users user_id, Product product_id, LocalDateTime createdAt) {
		super();
		this.id = id;
		this.user = user_id;
		this.product = product_id;
		this.createdAt = createdAt;
	}

	public wishlist() {
		super();
		// TODO Auto-generated constructor stub
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public users getUser() {
		return user;
	}

	public void setUser(users user_id) {
		this.user = user_id;
	}

	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product_id) {
		this.product = product_id;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}
	
}
