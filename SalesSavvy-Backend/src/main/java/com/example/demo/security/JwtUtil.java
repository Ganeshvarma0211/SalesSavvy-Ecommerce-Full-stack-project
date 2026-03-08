package com.example.demo.security;

import java.util.Date;

import javax.crypto.SecretKey;

import org.springframework.stereotype.Service;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;

@Service
public class JwtUtil {
	
	private final SecretKey SIGNING_KEY = Keys.secretKeyFor(SignatureAlgorithm.HS512);
	
	public String generateToken(String userName) {
		String token = Jwts.builder()
						.setSubject(userName)
						.setIssuedAt(new Date())
						.setExpiration(new Date(System.currentTimeMillis()+ 1000 * 60 * 60))
						.signWith(SIGNING_KEY)
						.compact();
						
		return token;
	}
	
	public String getUsernameFromToken(String token) {
	    try {
	        Claims claims = Jwts.parserBuilder()
	                            .setSigningKey(SIGNING_KEY)
	                            .build()
	                            .parseClaimsJws(token)
	                            .getBody();
	        return claims.getSubject();
	    } catch (Exception e) {
	        return null;
	    }
	}
	
	
	public boolean validateToken(String token) {
	    try {
	        Jwts.parserBuilder()
	            .setSigningKey(SIGNING_KEY)
	            .build()
	            .parseClaimsJws(token); 
	        return true;
	    } catch (Exception e) {
	        return false;
	    }
	}

}
