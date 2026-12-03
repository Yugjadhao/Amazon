
package com.tka.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.tka.model.Product;
import com.tka.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ProductController {

    private static final Logger logger =
            LoggerFactory.getLogger(ProductController.class);

    @Autowired
    ProductService productService;

    @GetMapping("/products")
    public String getProducts(Model model) {

        logger.info("Fetching all products started");

        List<Product> allProducts = productService.getAllProducts();

        model.addAttribute("allProducts", allProducts);

        logger.info("Products fetched successfully. Total products: {}",
                allProducts.size());

        return "products";
    }

    @PostMapping("/add-to-cart")
    public String addToCart(int productId, HttpSession session) {

        logger.info("Adding product to cart. Product ID: {}", productId);

        Product product = productService.getProductById(productId);

        if (product == null) {

            logger.warn("Product not found. Product ID: {}", productId);

            return "redirect:/products";
        }

        List<Product> cart = (List<Product>) session.getAttribute("cart");

        if (cart == null) {

            cart = new ArrayList<>();

            logger.info("New cart created");
        }

        cart.add(product);

        session.setAttribute("cart", cart);

        logger.info("Product added to cart successfully");

        return "redirect:/cart";
    }

    @GetMapping("/cart")
    public String viewCart(HttpSession session, Model model) {

        logger.info("Viewing cart started");

        List<Product> cart = (List<Product>) session.getAttribute("cart");

        if (cart == null) {

            cart = new ArrayList<>();

            logger.info("Cart is empty");
        }

        model.addAttribute("cartItems", cart);

        logger.info("Cart displayed. Total items: {}", cart.size());

        return "cart";
    }
}
