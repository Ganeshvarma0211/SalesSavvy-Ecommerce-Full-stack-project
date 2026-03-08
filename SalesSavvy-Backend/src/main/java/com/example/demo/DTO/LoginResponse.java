package com.example.demo.DTO;

import com.example.demo.Entity.users;

public class LoginResponse {
	
	private String token;
    private users user;

    public LoginResponse(String token, users user) {
        this.token = token;
        this.user = user;
    }

    public String getToken() {
        return token;
    }

    public users getUser() {
        return user;
    }

}
