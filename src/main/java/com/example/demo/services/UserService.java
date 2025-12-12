package com.example.demo.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.entities.User;
import com.example.demo.repositories.UserRepository;

@Service
public class UserService {
	@Autowired
	private UserRepository userrepo;
	public boolean insert(User obj) {
		boolean status = false;
		try {
			userrepo.save(obj);
			status = true;
		}
		catch (Exception e) {
			e.printStackTrace();
			status = false;
		}
		return status;
		
	}
	public User checkLogin(String email, String password) {
		User obj = userrepo.findByEmail(email);
		if(obj != null && obj.getPassword().equals(password)) {
			return obj;
		}
		return null;
	}
	
	
}
