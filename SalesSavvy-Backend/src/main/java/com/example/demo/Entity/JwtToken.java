package com.example.demo.Entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name="jwt_token")
public class JwtToken {
	
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	int token_id;
	
	@ManyToOne
	@JoinColumn(name = "user_id", referencedColumnName = "user_id")
	users user_id;
	@Column
	String token;
	@Column
	String created_at;
	@Column
	String expiry_at;
	public JwtToken() {
		super();
		// TODO Auto-generated constructor stub
	}
	public JwtToken(int token_id, users user_id, String token, String created_at, String expiry_at) {
		super();
		this.token_id = token_id;
		this.user_id = user_id;
		this.token = token;
		this.created_at = created_at;
		this.expiry_at = expiry_at;
	}
	public JwtToken(users user_id, String token, String created_at, String expiry_at) {
		super();
		this.user_id = user_id;
		this.token = token;
		this.created_at = created_at;
		this.expiry_at = expiry_at;
	}
	public int getToken_id() {
		return token_id;
	}
	public void setToken_id(int token_id) {
		this.token_id = token_id;
	}
	public users getUser_id() {
		return user_id;
	}
	public void setUser_id(users user_id) {
		this.user_id = user_id;
	}
	public String getToken() {
		return token;
	}
	public void setToken(String token) {
		this.token = token;
	}
	public String getCreated_at() {
		return created_at;
	}
	public void setCreated_at(String created_at) {
		this.created_at = created_at;
	}
	public String getExpiry_at() {
		return expiry_at;
	}
	public void setExpiry_at(String expiry_at) {
		this.expiry_at = expiry_at;
	}
	
}
