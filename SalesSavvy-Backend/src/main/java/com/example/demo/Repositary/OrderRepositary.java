package com.example.demo.Repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.Entity.Order;
import com.example.demo.Entity.users;

public interface OrderRepositary extends JpaRepository<Order, String>{
	List<Order> findByUser(users user);
}
