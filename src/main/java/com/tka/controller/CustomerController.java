package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

	@Autowired
	CustomerService customerService;
	
	@PostMapping("/verify-login")
	public String verifyLogin(String email,String password,Model model,HttpSession session) {
		
		Customer customer=customerService.verifyLogin( email, password);
		
		if(customer!=null) {
			
			session.setAttribute("userID", customer.getId());
			session.setAttribute("customerName", customer.getName());
			
			model.addAttribute("msg", "Login successfully" );
			return "home";
		}
		
		model.addAttribute("msg", "Invalid email or password" );
		return "login";
	}
	
	@PostMapping("/save-customer")
	public String registerCustomer(Customer customer,Model model) {

	    customerService.registerCustomer(customer);
	    
	    model.addAttribute("msg", "Registration successful. Please Login");

	    return "login";
	}
	
	@GetMapping("/profile")
	public String getProfileDetails(Model model, HttpSession session) {

	    Integer cid = (Integer) session.getAttribute("userID");

	    Customer customer = customerService.getCustomerById(cid);

	    model.addAttribute("customer", customer);

	    return "profile";
	}
	
	@GetMapping("/edit-profile")
	public String editProfileDetails(Model model, HttpSession session) {

	    Integer cid = (Integer) session.getAttribute("userID");

	    Customer customer = customerService.getCustomerById(cid);

	    model.addAttribute("customer", customer);

	    return "editProfile";
	}

	
	@PostMapping("/update-customer")
	public String updateCustomerDetails(@ModelAttribute Customer customer, Model model) {

	    customerService.registerCustomer(customer);

	    model.addAttribute("customer", customer);
	    model.addAttribute("msg", "Profile Updated successfully");

	    return "login";
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {

	    session.invalidate();

	    return "redirect:/login?msg=Logout successfully";
	}
	
}
