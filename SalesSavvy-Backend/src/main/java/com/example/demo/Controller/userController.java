package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.example.demo.DTO.LoginResponse;
import com.example.demo.Entity.users;
import com.example.demo.Repositary.usersRepositary;
import com.example.demo.Service.userService;

import jakarta.servlet.http.HttpServletRequest;

@RestController
@CrossOrigin(origins = "http://localhost:5173")
@RequestMapping("/auth")
public class userController {

    @Autowired
    userService userservice;
    
    @Autowired
    usersRepositary repo;

    @PostMapping("/res")
    public String register(@RequestBody users u) {
        users u1 = userservice.register(u);
        if (u1 != null) return "Success";
        return "failure";
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody users u) {
        String token = userservice.login(u);
        if (token == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                                 .body("Invalid credentials");
        }
        users dbuser = repo.findByUserName(u.getUserName());
        dbuser.setPassword(null);
        LoginResponse response = new LoginResponse(token, dbuser);
        return ResponseEntity.ok(response);
    }


    @PostMapping("/logout")
    public String logout(HttpServletRequest request) {
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String token = authHeader.substring(7);
            userservice.logoutByToken(token);
            return "Logged out";
        }
        return "No token provided";
    }
}
