//package com.dhvani;
//
//
//
//import org.aspectj.lang.annotation.After;
//import org.aspectj.lang.annotation.AfterReturning;
//import org.aspectj.lang.annotation.AfterThrowing;
//import org.aspectj.lang.annotation.Aspect;
//import org.aspectj.lang.annotation.Before;
//import org.springframework.stereotype.Component;
//import org.slf4j.Logger;
//import org.slf4j.LoggerFactory;
//
//
//@Aspect
//@Component
//public class LoginAspect 
//{
//	private static final Logger LOGGER = LoggerFactory.getLogger(LoginAspect.class);
//	
//	@Before("execution(* com.dhvani.HomeController.getAllProducts(..))")
//	public void logBefore()
//	{
//		LOGGER.info("Entering getAllProducts() method - request received");
//	}
//	
//	@After("execution(* com.dhvani.HomeController.getAllProducts(..))")
//	public void logAfterFinnaly()
//	{
//		LOGGER.info("Exiting getAllProducts() method - execution completed");
//	}
//	
//	@AfterReturning("execution(* com.dhvani.HomeController.getAllProducts(..))")
//	public void logAfterReturning()
//	{
//		LOGGER.info("getAllProducts() executed successfully - response sent");
//	}
//	
//	@AfterThrowing("execution(* com.dhvani.HomeController.getAllProducts(..))")
//	public void logException()
//	{
//		LOGGER.info("Exception occurred while executing getAllProducts()");
//	}
//	
//	
//
//	
//}
