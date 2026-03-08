package com.example.demo.Repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.Entity.Cart;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.users;


public interface CartRepositary extends JpaRepository<Cart, Integer>{
	Cart findByUserAndProduct(users user, Product product);

    List<Cart> findByUser(users user);

    void deleteByUserAndProduct(users user, Product product);
    
    void deleteByUser(users user);
    
}
