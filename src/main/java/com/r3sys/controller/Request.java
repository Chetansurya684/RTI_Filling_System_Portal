package com.r3sys.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.r3sys.model.citizen;
import com.r3sys.model.rti_requests;
import com.r3sys.Dao.rti_requestsDao;
@Controller
public class Request {
	
@Autowired
    ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
    rti_requests rti_requestsObj = context.getBean("rti_requests", rti_requests.class);
   rti_requestsDao rti_requestsDao =  context.getBean("rti_requestsDao",rti_requestsDao.class);
   @RequestMapping("/AddRTIrequest")
	public String Addrequest() {
		System.out.println("Opening Login page..");
		return "AddRTIrequest";
	}
   
  

	
   
   @PostMapping("/SubmitRequestrti")
   public String submitRTIRequest(HttpServletRequest request) {

       // Create and populate RTI request object
       rti_requests rti = new rti_requests();
       
       rti.setCiticontact(request.getParameter("citicontact"));
       rti.setRtidate(request.getParameter("rtidate"));
       rti.setRtiDepartment(request.getParameter("rtiDepartment"));
       rti.setRtiSubject(request.getParameter("rtiSubject"));
       rti.setRtiDesc(request.getParameter("rtiDesc"));

       // Save the RTI request to DB using DAO
       int result = rti_requestsDao.addrti_requests(rti);

       if (result > 0) {
           return "CitizenDashboard";  // Redirect to success page
       } else {
           return "error";  // Show error page
       }
   }
   @GetMapping("/ViewRTIrequest")
   public String viewRTIRequests(HttpServletRequest request) {
       List<rti_requests> list = rti_requestsDao.getAllrti_requests();
       request.setAttribute("rti_requestsList", list);
       return "ViewRTIrequest";
   }
}

