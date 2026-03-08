package com.example.demo.Repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.Entity.Product;
import com.example.demo.Entity.users;
import com.example.demo.Entity.wishlist;

public interface WishListRepositary extends JpaRepository<wishlist, Integer>{
	boolean existsByUserAndProduct(users user, Product product); 
	
	public List<wishlist> findByUser(users user);
	
	void deleteByUserAndProduct(users user, Product product);
	
	wishlist findByUserAndProduct(users user, Product product);

}
