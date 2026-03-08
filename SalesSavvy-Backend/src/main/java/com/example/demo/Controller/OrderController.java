package com.example.demo.Controller;

import java.security.Principal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.Entity.users;
import com.example.demo.Repositary.usersRepositary;
import com.example.demo.Service.OrderService;

@RestController
@RequestMapping("/orders")
public class OrderController {
	
	@Autowired
	usersRepositary ur;
	
	@Autowired
	OrderService os;
	
	@PostMapping("/place")
	public ResponseEntity<String> placeOrder(@RequestParam String address, Principal principal) {
		if(principal == null) {
			return ResponseEntity.status(401).body("Unauthorized");
		}
		users user = ur.findByEmail(principal.getName());
		if(user==null) {
			return ResponseEntity.status(401).body("User not found");
		}
		
		return ResponseEntity.ok(os.placeOrder(user,address));
	}
}
