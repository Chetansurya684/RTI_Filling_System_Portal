package com.r3sys.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
@Controller
public class HomeController {
	@RequestMapping("/")
    public String showHomePage() {
        return "index"; // If you have index.jsp in /WEB-INF/views/
    }
}