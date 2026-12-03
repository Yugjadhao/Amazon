package com.tka.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;

import com.tka.dao.CustomerDao;
import com.tka.model.Customer;
import com.tka.model.Product;
import com.tka.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

	@Autowired
	private JavaMailSender mailSender;

	@Autowired
	private CustomerService customerService;

	@Value("${spring.mail.username}")
	private String senderEmail;

	@PostMapping("/place-order")
	public String placeOrder(HttpSession session) {

		Integer userId = (Integer) session.getAttribute("userID");

		if (userId == null) {
			return "redirect:/login";
		}

		List<Product> cart = (List<Product>) session.getAttribute("cart");

		if (cart == null || cart.isEmpty()) {
			return "redirect:/cart";
		}

		Customer customer = customerService.getCustomerById(userId);

		if (customer == null) {
			return "redirect:/login";
		}

		double total = 0;

		StringBuilder orderDetails = new StringBuilder();

		for (Product product : cart) {

			total += product.getPrice();

			orderDetails.append("\nProduct: ").append(product.getProductname()).append("\nPrice: ₹")
					.append(product.getPrice()).append("\n");
		}

		// Create confirmation email

		SimpleMailMessage message = new SimpleMailMessage();

		message.setFrom(senderEmail);

		message.setTo(customer.getEmail());

		message.setSubject("Order Confirmation - Amazon Clone");

		message.setText("Hello " + customer.getName() + ",\n\n" + "Your order has been successfully placed!\n\n"
				+ "Order Details:\n" + orderDetails + "\nTotal Amount: ₹" + total
				+ "\n\nThank you for shopping with us!\n\n" + "Amazon Clone Team");

		try {

			mailSender.send(message);

			// Clear cart after successful email sending

			session.removeAttribute("cart");

			return "redirect:/order-success";

		} catch (Exception e) {

			e.printStackTrace();

			return "redirect:/cart?emailError";

		}
	}

	@PostMapping("/order-success")
	public String orderSuccessPost() {
		return "order-success";
	}

	@org.springframework.web.bind.annotation.GetMapping("/order-success")
	public String orderSuccess() {
		return "order-success";
	}

}
