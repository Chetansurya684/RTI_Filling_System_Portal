package com.r3sys.controller;


import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.r3sys.Dao.AdminDao;
import com.r3sys.model.Admin;

@Controller
public class AdminController {
	
	
/*ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	Admin admin = context.getBean("admin",Admin.class);
	AdminDao adminDao = context.getBean(AdminDao.class);
	*/
	@RequestMapping("/AdminLogin")
	public String home() {
		System.out.println("Opening Login page..");
		return "AdminLogin";
	}

	@RequestMapping(path = "/AdminLoginForm", method = RequestMethod.POST)
	public String submitLogin(HttpServletRequest request) {
		String citiemail = request.getParameter("email");
		String citipassword = request.getParameter("password");
		System.out.println(citiemail);
		if (citiemail.equals("admin@gmail.com") && citipassword.equals("admin")) {

			return "AdminDashboard";
		} else {
			return "index";
		}
	}
}