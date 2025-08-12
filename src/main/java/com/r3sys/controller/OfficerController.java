package com.r3sys.controller;

import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.r3sys.Dao.officerDao;
import com.r3sys.Dao.responsesDao;
import com.r3sys.model.officer;
import com.r3sys.model.responses;

@Controller
public class OfficerController {

    ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
    officer officerObj = context.getBean("officer", officer.class);
    officerDao officerDao = (officerDao) context.getBean("officerDao");

    @RequestMapping("/OfficerLogin1")
    public String home() {
        return "OfficerLogin1";
    }

    @RequestMapping(path = "/submitOfficerLogin1", method = RequestMethod.POST)
    public String submitLogin(HttpServletRequest request) {
        String offemail = request.getParameter("offemail");
        String offpassword = request.getParameter("offpassword");

        if (offemail.equals("Officer@gmail.com") && offpassword.equals("Officer")) {
            return "OfficerDashboard";
        } else {
            return "index";
        }
    }

    @GetMapping("/AddOfficer")
    public String showAddOfficerForm() {
        return "AddOfficer";
    }

    @PostMapping("/submitAddOfficer")
    public String addOfficerDetails(HttpServletRequest request, Model model) {
        officerObj.setOffname(request.getParameter("offname"));
        officerObj.setOffemail(request.getParameter("offemail"));
        officerObj.setOffdepartment(request.getParameter("offdepartment"));
        officerObj.setOffcontact(request.getParameter("offcontact"));

        int i = officerDao.addofficer(officerObj);
        if (i > 0) {
            return "AdminDashboard";
        } else {
            return "error";
        }
    }

    @GetMapping("/DeleteOfficer")
    public String showDeleteOfficer() {
        return "DeleteOfficer"; // JSP form to input officer ID
    }

    @PostMapping("/DeleteOfficerform")
    public String deleteOfficer(HttpServletRequest request, Model model) {
        int officerId = Integer.parseInt(request.getParameter("offId")); // getting ID from form

        int result = officerDao.deleteOfficerById(officerId); // updated DAO method

        if (result > 0) {
            model.addAttribute("message", "Officer deleted successfully!");
            return "AdminDashboard"; // success
        } else {
            model.addAttribute("error", "No officer found with ID " + officerId);
            return "DeleteOfficer"; // return back to form with error
        }
    }


    @RequestMapping("/ViewAllOfficers")
    public String viewOfficers(Model model) {
        List<officer> officerList = officerDao.getAllofficer();
        model.addAttribute("officerList", officerList);
        return "ViewAllOfficers";
    }

}
