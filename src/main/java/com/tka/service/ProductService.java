package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Product;
import com.tka.dao.ProductDao;

@Service
public class ProductService {

	@Autowired
	ProductDao productDao;
	
	public List<Product> getAllProducts() {
		
		return productDao.findAll();
	}

	public Product getProductById(int id) {
		 Product product = productDao.findById(id).orElse(null);

		    if (product != null) {

		        // Initialize product fields
		        product.getProductname();
		        product.getCategory();
		        product.getPrice();
		        product.getImagepath();
		    }

		    return product;
	}

}
