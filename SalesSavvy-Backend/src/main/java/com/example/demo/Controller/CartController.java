package com.example.demo.Controller;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.DTO.CartResponseDTO;
import com.example.demo.Entity.Cart;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.users;
import com.example.demo.Repositary.ProductRepository;
import com.example.demo.Repositary.usersRepositary;
import com.example.demo.Service.CartService;

@RestController
@RequestMapping("/cart")
public class CartController {
	
	 @Autowired 
	 private CartService cs;
	 @Autowired 
	 private usersRepositary ur;
	 @Autowired 
	 private ProductRepository pr;
	
	@PostMapping("/add/{productId}")
    public ResponseEntity<String> addToCart(
            @PathVariable int productId,
            Principal principal) {

        users user = ur.findByEmail(principal.getName());
        Product product = pr.findById(productId).orElseThrow();

        return ResponseEntity.ok(cs.addToCart(user, product));
    }
	
	@GetMapping("/display")
    public List<CartResponseDTO> getCart(Principal principal) {
        users user = ur.findByEmail(principal.getName());
        return cs.getCart(user);
    }
	
	@PostMapping("/remove/{productId}")
	public ResponseEntity<String> remove(
	        @PathVariable int productId,
	        Principal principal) {
	    if (principal == null) {
	        return ResponseEntity.status(401).body("Unauthorized");
	    }
	    users user = ur.findByEmail(principal.getName());

	    if (user == null) {
	        return ResponseEntity.status(401).body("User not found");
	    }

	    Product product = pr.findById(productId)
	            .orElseThrow(() -> new RuntimeException("Product not found"));

	    boolean removed = cs.removeFromCart(user, product);

	    if (!removed) {
	        return ResponseEntity.badRequest().body("Product not in cart");
	    }

	    return ResponseEntity.ok("Removed from cart");
	}
	
	@PostMapping("/increase/{productId}")
	public ResponseEntity<String> increase(@PathVariable int productId, Principal principal){
		 if (principal == null) {
		        return ResponseEntity.status(401).body("Unauthorized");
		}
		users user = ur.findByEmail(principal.getName());
		if(user == null) {
			return ResponseEntity.status(401).body("User not found");
		}
		Product product = pr.findById(productId).orElseThrow(() -> new RuntimeException("Product not found"));
		String res = cs.increase(user, product);
		return ResponseEntity.ok(res);
	}
	
	@PostMapping("/decrease/{productId}")
	public ResponseEntity<String> decrease(@PathVariable int productId, Principal principal){
		if(principal == null) {
			return ResponseEntity.status(401).body("Unauthorized");
		}
		users user = ur.findByEmail(principal.getName());
		if(user==null) {
			return ResponseEntity.status(401).body("User not found");
		}
		Product product = pr.findById(productId).orElseThrow(() -> new RuntimeException("Product not found"));
		String res = cs.decrease(user, product);
		return ResponseEntity.ok(res);
	}
}
