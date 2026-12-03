
package com.tka.aspect;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.After;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Aspect
@Component
public class LoginCheckAspect {

	@Around("execution(* com.tka.controller.CustomerController.getProfileDetails(..)) || " +
	        "execution(* com.tka.controller.CustomerController.editProfileDetails(..)) || " +
	        "execution(* com.tka.controller.CustomerController.updateCustomerDetails(..))")

	public Object checkLogin(ProceedingJoinPoint joinPoint) throws Throwable {

	    System.out.println("AOP EXECUTED: " + joinPoint.getSignature().getName());

	    ServletRequestAttributes attributes =
	            (ServletRequestAttributes) RequestContextHolder.currentRequestAttributes();

	    HttpServletRequest request = attributes.getRequest();

	    HttpSession session = request.getSession(false);

	    if (session == null || session.getAttribute("userID") == null) {

	        System.out.println("User not logged in");

	        return "redirect:/login?msg=Please login first";
	    }

	    System.out.println("User already logged in");

	    return joinPoint.proceed();
	}
	
	 @After("execution(* com.tka.controller.CustomerController.getProfileDetails(..)) || " +
	           "execution(* com.tka.controller.CustomerController.editProfileDetails(..)) || " +
	           "execution(* com.tka.controller.CustomerController.updateCustomerDetails(..))")

	    public void afterMethod(org.aspectj.lang.JoinPoint joinPoint) {

	        System.out.println("AFTER AOP EXECUTED: " +
	                joinPoint.getSignature().getName());

	        System.out.println("Controller method execution completed");
	    }
}
