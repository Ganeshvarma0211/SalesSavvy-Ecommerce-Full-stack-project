package com.example.demo.Repositary;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.Entity.OrderItem;

public interface OrderItemRepository extends JpaRepository<OrderItem, Integer>{

}
