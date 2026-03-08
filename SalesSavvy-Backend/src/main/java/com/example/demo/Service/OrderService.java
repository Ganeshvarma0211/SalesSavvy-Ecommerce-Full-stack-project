package com.example.demo.Service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.demo.Entity.Cart;
import com.example.demo.Entity.Order;
import com.example.demo.Entity.OrderItem;
import com.example.demo.Entity.OrderStatus;
import com.example.demo.Entity.PaymentStatus;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.users;
import com.example.demo.Repositary.CartRepositary;
import com.example.demo.Repositary.OrderItemRepository;
import com.example.demo.Repositary.OrderRepositary;
import com.example.demo.Repositary.ProductRepository;


@Service
public class OrderService {
	
	@Autowired
	private CartRepositary cr;
	
	@Autowired
	OrderRepositary or;
	
	@Autowired
	OrderItemRepository oir;
	
	@Autowired
	ProductRepository pr;
	
	@Transactional
	public String placeOrder(users user, String address) {
		
		List<Cart> cartItems = cr.findByUser(user);
		if (cartItems.isEmpty()) {
            return "Cart is empty";
        }
		BigDecimal totalAmount = BigDecimal.ZERO;
		for(Cart cart : cartItems) {
			Product product = cart.getProduct();
            if (cart.getQuantity() > product.getStock()) {
                return "Insufficient stock for " + product.getName();
            }
            BigDecimal itemTotal = product.getPrice().multiply(BigDecimal.valueOf(cart.getQuantity()));
            totalAmount = totalAmount.add(itemTotal);
		}
		
		Order order = new Order();
		order.setOrderId(generateOrderId());
        order.setUser(user);
        order.setTotalAmount(totalAmount);
        order.setAddress(address);
        order.setStatus(OrderStatus.PLACED);
        order.setPaymentStatus(PaymentStatus.PENDING);

        or.save(order);
        
        for (Cart cart : cartItems) {

            Product product = cart.getProduct();
            OrderItem item = new OrderItem();
            item.setOrder(order);
            item.setProduct(product);
            item.setQuantity(cart.getQuantity());
            item.setPricePerUnit(product.getPrice());
            oir.save(item);
            product.setStock(product.getStock() - cart.getQuantity());
            pr.save(product);
        }
        
        cr.deleteByUser(user);

        return "Order placed successfully. Order ID: " + order.getOrderId();
		
	}
	private String generateOrderId() {
        return "ORD-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

}
