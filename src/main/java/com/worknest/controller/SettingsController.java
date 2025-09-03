package com.worknest.controller;

import com.worknest.model.User;
import com.worknest.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;

@Controller
public class SettingsController {

    @Autowired
    private UserService userService;

    private Long getCurrentUserId(HttpSession session) {
        Object uid = session.getAttribute("userId");
        return uid == null ? null : (Long) uid;
    }

    @GetMapping("/settings")
    public String viewSettings(Model model, HttpSession session) {
        System.out.println("SettingsController: /settings endpoint called");
        Long userId = getCurrentUserId(session);
        
        if (userId == null) {
            return "redirect:/login";
        }
        
        User user = userService.findById(userId);
        model.addAttribute("user", user);
        
        return "settings";
    }
    
    @PostMapping("/settings/update")
    public String updateSettings(
            @RequestParam(required = false, defaultValue = "false") boolean darkMode,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        Long userId = getCurrentUserId(session);
        if (userId == null) {
            return "redirect:/login";
        }
        
        // Store theme preference in session
        session.setAttribute("darkMode", darkMode);
        redirectAttributes.addFlashAttribute("successMessage", "Settings updated successfully");
        
        return "redirect:/settings";
    }
}