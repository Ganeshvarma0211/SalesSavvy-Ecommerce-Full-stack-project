package com.example.demo.Controller;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.DTO.ProductResponseDTO;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.users;
import com.example.demo.Entity.wishlist;
import com.example.demo.Repositary.ProductRepository;
import com.example.demo.Repositary.usersRepositary;
import com.example.demo.Service.WishListService;

@RestController
@RequestMapping("/wishlist")
public class WishListController {
	
	@Autowired
	usersRepositary ur;
	@Autowired
	ProductRepository pr;
	@Autowired
	WishListService ws;
	
	@PostMapping("/add/{productId}")
	public ResponseEntity<String> addToWishlist(
	        @PathVariable int productId,
	        Principal principal) {
	    if (principal == null) {
	        return ResponseEntity.status(401).body("Unauthorized");
	    }
	    users user = ur.findByEmail(principal.getName());
	    if (user == null) {
	        return ResponseEntity.status(401).body("User not found");
	    }
	    Product product = pr.findById(productId).orElseThrow();
	    ws.addProduct(user, product);
	    return ResponseEntity.ok("Added to wishlist");
	}
	
	@GetMapping("/display")
	public List<ProductResponseDTO> getAllWishlist(Principal principal){
		users user = ur.findByEmail(principal.getName());
		return ws.getWishList(user);
	}
	
	@PostMapping("/delete/{productId}")
	public ResponseEntity<String> delete(@PathVariable int productId, Principal principal) {
		 if (principal == null) {
		        return ResponseEntity.status(401).body("Unauthorized");
		 }
		users user = ur.findByEmail(principal.getName());
		Product product = pr.findById(productId).orElseThrow();
		 if (user == null) {
		        return ResponseEntity.status(401).body("User not found");
		}
		if(!ws.delete(user, product)) {
			return ResponseEntity.badRequest().body("Product not in wishlist");
		}
		
		return ResponseEntity.ok("successful");
	}



}
