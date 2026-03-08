package com.example.demo.Repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.Entity.users;

@Repository
public interface usersRepositary extends JpaRepository<users, Integer>{
	
	public users findByUserName(String userName);
	
	public users findByEmail(String email);
}
