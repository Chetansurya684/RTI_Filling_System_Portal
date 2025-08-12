package com.r3sys.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.r3sys.Dao.citizenDao;

import com.r3sys.model.citizen;



@Controller
public class citizenController {

	
ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	citizen citizen = context.getBean("citizen",citizen.class);
	citizenDao citizenDao = context.getBean(citizenDao.class);
	
	@RequestMapping("/CitizenLogin")
	public String home() {
		System.out.println("Opening Login page..");
		return "CitizenLogin";
	}

	@RequestMapping(path = "/CitizenLoginForm", method = RequestMethod.POST)
	public String submitLogin(HttpServletRequest request) {
		String citiemail = request.getParameter("citiemail");
		String citipassword = request.getParameter("citipassword");
		System.out.println(citiemail);
		if (citiemail.equals("user@gmail.com") && citipassword.equals("user")) {

			return "CitizenDashboard";
		} else {
			return "index";
		}
	}
	@RequestMapping("/CitizenRegister")
	public String Welcomehome() {
		System.out.println("Opening Login page..");
		return "CitizenRegister";
	}

	@RequestMapping(path = "/submitCitizenRegister", method = RequestMethod.POST)
	public String submitUserRegister(HttpServletRequest request) {
		citizen citizen = new citizen();

	    citizen.setCitiName(request.getParameter("citiName"));
	    citizen.setCitiemail(request.getParameter("citiemail"));
	    citizen.setCitiaadharNumber(request.getParameter("citiaadharNumber"));
	    citizen.setCitiaddress(request.getParameter("citiaddress"));
	    citizen.setCitipassword(request.getParameter("citipassword"));

	    int i = citizenDao.addcitizen(citizen);
        if (i > 0) {
            return "AdminDashboard";
        } else {
            return "error";
        }
    }
	@RequestMapping("/ViewCitizens")
    public String viewCitizens(HttpServletRequest request, Model model) {
        List<citizen> list = citizenDao.getAllcitizen(); // You must implement this method in DAO
        request.setAttribute("citizenList", list);
        return "ViewCitizens"; // Make sure this matches your JSP file name (ViewCitizens.jsp)
    }
}

	


/*
 * @GetMapping("/AddOfficer") public String showAddOfficerForm() { return
 * "AddOfficer"; }
 * 
 * @PostMapping("/AddOfficer") public String processOfficerForm(@RequestParam
 * String offname,
 * 
 * @RequestParam String offemail,
 * 
 * @RequestParam String offcontact, Model model) {
 * 
 * 
 * model.addAttribute("message", "Officer added successfully!"); return
 * "AdminDashboard"; } }
 */
