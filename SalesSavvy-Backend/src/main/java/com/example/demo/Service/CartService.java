package com.example.demo.Service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.DTO.CartResponseDTO;
import com.example.demo.Entity.Cart;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.ProductImage;
import com.example.demo.Entity.users;
import com.example.demo.Repositary.CartRepositary;
import com.example.demo.Repositary.ProductImageRepositary;

@Service
public class CartService {
	
	 @Autowired
	 private CartRepositary cartRepo;
	 
	 @Autowired
	 private ProductImageRepositary productImageRepo;
	
	public String addToCart(users user, Product product) {
        Cart existing = cartRepo.findByUserAndProduct(user, product);
        if (existing != null) {
            existing.setQuantity(existing.getQuantity() + 1);
            cartRepo.save(existing);
            return "Quantity increased";
        }
        Cart cart = new Cart();
        cart.setUser(user);
        cart.setProduct(product);
        cart.setQuantity(1);
        cartRepo.save(cart);
        return "Added to cart";
    }
	
	public List<CartResponseDTO> getCart(users user) {

	    List<Cart> cartList = cartRepo.findByUser(user);
	    List<CartResponseDTO> result = new ArrayList<>();

	    for (Cart c : cartList) {
	        Product p = c.getProduct();
	        ProductImage img = productImageRepo.findByProductId(p.getProductId());
	        String imageUrl = img != null ? img.getImageUrl() : null;
	        CartResponseDTO dto = new CartResponseDTO(
	                p.getProductId(),
	                p.getName(),
	                p.getPrice(),
	                imageUrl,
	                c.getQuantity()
	        );

	        result.add(dto);
	    }
	    return result;
	}
	
	public boolean removeFromCart(users user, Product product) {
	    Cart cart = cartRepo.findByUserAndProduct(user, product);
	    if (cart != null) {
	        cartRepo.delete(cart); 
	        return true;
	    }
	    return false;
	}
	
	public String increase(users user, Product product) {
		Cart cart = cartRepo.findByUserAndProduct(user, product);
		int quantity = cart.getQuantity();
		if(quantity<cart.getProduct().getStock()) {
			cart.setQuantity(quantity+1);
			cartRepo.save(cart);
			return "ok";
		}else {
			return "out of stock";
		}
	}
	
	public String decrease(users user, Product product) {
		Cart cart = cartRepo.findByUserAndProduct(user, product);
		int quantity = cart.getQuantity();
		if(quantity>1) {
			cart.setQuantity(quantity-1);
			cartRepo.save(cart);
			return "decreased";
		}else {
			cartRepo.delete(cart);
			return "removed";
		}
	}
}
