package com.example.demo.Service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.example.demo.Entity.JwtToken;
import com.example.demo.Entity.users;
import com.example.demo.Repositary.JwtRepositary;
import com.example.demo.Repositary.usersRepositary;
import com.example.demo.security.JwtUtil;

@Service
public class userService {
	
	@Autowired
	usersRepositary repo;
	
	@Autowired
	JwtUtil jwtutil;
	
	@Autowired
	JwtRepositary jr;
	
	@Autowired
	private PasswordEncoder encoder;
	
	public users register(users u) {
		String rawpassword = u.getPassword();
		String hashedPassword = encoder.encode(rawpassword);
		u.setPassword(hashedPassword);
		return repo.save(u);
	}
	
	public String login(users u) {
		users dbuser = repo.findByUserName(u.getUserName());
		if(dbuser==null) {
			return null;
		}
		
		if(!encoder.matches(u.getPassword(), dbuser.getPassword())) {
			System.out.println("null");
			return null;
		}
		
		String token = jwtutil.generateToken(dbuser.getEmail());

		
		JwtToken jt = new JwtToken();
		jt.setUser_id(dbuser);
		jt.setToken(token);
		jt.setCreated_at(java.time.LocalDateTime.now().toString());
	    jt.setExpiry_at(java.time.LocalDateTime.now().plusHours(1).toString());
	    jr.save(jt);
	    return token;
		
	}
	
	 public void logoutByToken(String token) {
	        JwtToken db = jr.findByToken(token);
	        if (db != null) jr.delete(db);
	 }

}
