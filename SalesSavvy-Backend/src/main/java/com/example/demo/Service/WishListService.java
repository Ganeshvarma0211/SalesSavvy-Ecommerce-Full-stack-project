package com.example.demo.Service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.DTO.ProductResponseDTO;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.ProductImage;
import com.example.demo.Entity.users;
import com.example.demo.Entity.wishlist;
import com.example.demo.Repositary.ProductImageRepositary;
import com.example.demo.Repositary.WishListRepositary;

@Service
public class WishListService {
	
	@Autowired
	WishListRepositary wish;
	
	 @Autowired
	private ProductImageRepositary productImage;
	
	public void addProduct(users user, Product product) {
		if(!wish.existsByUserAndProduct(user, product)) {
			wishlist w = new wishlist();
			w.setUser(user);
			w.setProduct(product);
			wish.save(w);
		}
	}
	
	public List<ProductResponseDTO> getWishList(users user){
		List<ProductResponseDTO> pro = new ArrayList<>();
		List<wishlist> list =  wish.findByUser(user);
		for(wishlist w : list) {
			ProductImage PImage = productImage.findByProductId(w.getProduct().getProductId());
	    	   String imageUrl = null;
	           if (PImage != null) {
	               imageUrl = PImage.getImageUrl();
	           }
	           
	           ProductResponseDTO pdto = new ProductResponseDTO(w.getProduct().getProductId(),w.getProduct().getName(),w.getProduct().getPrice(),w.getProduct().getStock(),imageUrl); 
	    	   pro.add(pdto);
		}
		
		return pro;
	}
	
	public boolean delete(users user, Product product) {

	    wishlist item = wish.findByUserAndProduct(user, product);
	    if (item != null) {
	        wish.delete(item);  
	        return true;
	    }
	    return false;
	}

}
