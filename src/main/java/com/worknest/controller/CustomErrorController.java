package com.worknest.controller;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpServletRequest;

@Controller
public class CustomErrorController implements ErrorController {

    @RequestMapping("/error")
    public String handleError(HttpServletRequest request, Model model) {
        Object status = request.getAttribute(RequestDispatcher.ERROR_STATUS_CODE);
        Object message = request.getAttribute(RequestDispatcher.ERROR_MESSAGE);
        Object type = request.getAttribute(RequestDispatcher.ERROR_EXCEPTION_TYPE);
        String paramMessage = request.getParameter("message");
        
        model.addAttribute("status", status != null ? status : "Unknown");
        model.addAttribute("message", message != null ? message : "No message available");
        model.addAttribute("type", type != null ? type : "Unknown");
        
        // If we have a message parameter, use it as errorMessage
        if (paramMessage != null) {
            model.addAttribute("errorMessage", paramMessage);
        }
        
        return "error";
    }
}