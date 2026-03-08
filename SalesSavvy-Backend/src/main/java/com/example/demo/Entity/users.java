package com.example.demo.Entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class users {
	
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	int user_id;
	@Column
	String email;
	@Column
	String password;
	 @Column(name = "user_name") 
	String userName;
	@Column
	String role;
	public users() {
		super();
		// TODO Auto-generated constructor stub
	}
	public users(int user_id, String email, String password, String userName, String role) {
		super();
		this.user_id = user_id;
		this.email = email;
		this.password = password;
		this.userName = userName;
		this.role = role;
	}
	public users(String email, String password, String userName, String role) {
		super();
		this.email = email;
		this.password = password;
		this.userName = userName;
		this.role = role;
	}
	public int getUser_id() {
		return user_id;
	}
	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getUserName() {
		return userName;
	}
	public void setUser_name(String userName) {
		this.userName = userName;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}

}
