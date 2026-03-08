package com.example.demo.Service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.DTO.ProductResponseDTO;
import com.example.demo.Entity.Product;
import com.example.demo.Entity.ProductImage;
import com.example.demo.Repositary.ProductImageRepositary;
import com.example.demo.Repositary.ProductRepository;

@Service
public class ProductService {

    @Autowired
    private ProductRepository productRepository;
    
    @Autowired
    private ProductImageRepositary productImage;

    public List<ProductResponseDTO> getAllProducts() {
       List<Product> products = productRepository.findAll();
       List<ProductResponseDTO> pro = new ArrayList<>();
       
       for(Product p : products) {
    	   ProductImage PImage = productImage.findByProductId(p.getProductId());
    	   String imageUrl = null;
           if (PImage != null) {
               imageUrl = PImage.getImageUrl();
           }

    	   ProductResponseDTO pdto = new ProductResponseDTO(p.getProductId(),p.getName(),p.getPrice(),p.getStock(),imageUrl); 
    	   pro.add(pdto);
       }
       return pro;
    }
    
    
}
