package com.example.demo.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.entities.User;
import com.example.demo.repositories.UserRepository;
import com.example.demo.services.UserService;

@Controller
public class MyController {
	@Autowired private UserRepository userRepository;
	@Autowired private UserService userservice;
	@GetMapping("/regPage")
	public String openRegPage(Model model) {
//		model.addAttribute("User", new User());
		return "register";
	}
	
	@GetMapping("/loginPage")
	public String openloginPage() {
//		model.addAttribute("User", new User());
		return "login";
	}
	
	@PostMapping("/regForm")
	public String submitPage(@ModelAttribute("user") User user, Model model) {
		boolean status = userservice.insert(user);
		if(status) {
			model.addAttribute("SuccessMsg", "user registered successfully");
		}
		else {
			model.addAttribute("errorMsg", "user registeration failed");
		}
		return "login";
	}
 	
	@PostMapping("/loginForm")
    public String handleLogin(@ModelAttribute("user") User user, Model model) {
		User newObj = userservice.checkLogin(user.getEmail(), user.getPassword());
        if(newObj!=null) {
        	return "welcome";
        }
        model.addAttribute("errorMsg", "Invalid password or username!");
        return "login";
    }

}
