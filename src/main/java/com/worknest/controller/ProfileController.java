package com.worknest.controller;

import com.worknest.model.User;
import com.worknest.model.UserRole;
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
public class ProfileController {

    @Autowired
    private UserService userService;

    private Long getCurrentUserId(HttpSession session) {
        Object uid = session.getAttribute("userId");
        return uid == null ? null : (Long) uid;
    }

    @GetMapping("/profile")
    public String viewProfile(Model model, HttpSession session) {
        System.out.println("ProfileController: /profile endpoint called");
        Long userId = getCurrentUserId(session);
        
        if (userId == null) {
            return "redirect:/login";
        }
        
        User user = userService.findById(userId);
        model.addAttribute("user", user);
        
        return "profile";
    }
    
    @PostMapping("/profile/update")
    public String updateProfile(
            @RequestParam(required = false) String currentPassword,
            @RequestParam(required = false) String newPassword,
            @RequestParam(required = false) String confirmPassword,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        Long userId = getCurrentUserId(session);
        if (userId == null) {
            return "redirect:/login";
        }
        
        User user = userService.findById(userId);
        
        // Validate current password
        if (currentPassword != null && !currentPassword.isEmpty()) {
            if (!user.getPassword().equals(currentPassword)) {
                redirectAttributes.addFlashAttribute("errorMessage", "Current password is incorrect");
                return "redirect:/profile";
            }
            
            // Check if new password and confirm password match
            if (newPassword == null || newPassword.isEmpty()) {
                redirectAttributes.addFlashAttribute("errorMessage", "New password cannot be empty");
                return "redirect:/profile";
            }
            
            if (!newPassword.equals(confirmPassword)) {
                redirectAttributes.addFlashAttribute("errorMessage", "New password and confirm password do not match");
                return "redirect:/profile";
            }
            
            // Update password
            userService.updateUser(userId, newPassword, null);
            redirectAttributes.addFlashAttribute("successMessage", "Password updated successfully");
        }
        
        return "redirect:/profile";
    }
}