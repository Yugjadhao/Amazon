package com.tka.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.CustomerDao;
import com.tka.model.Customer;

@Service
public class CustomerService {
	
	@Autowired
	CustomerDao customerDao;

	public Customer verifyLogin(String email, String password) {
		return customerDao.findByEmailAndPassword(email,password);
	}

	public void registerCustomer(Customer customer) {
		customerDao.save(customer);
	}

	public Customer getCustomerById(Integer cid) {
		return customerDao.getById(cid);
	}
}
