package com.worknest.config;

import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.UUID;

public class CsrfInterceptor implements HandlerInterceptor {

    private static final String CSRF_TOKEN_ATTRIBUTE = "_csrf";
    private static final String CSRF_PARAMETER_NAME = "_csrf";

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession();
        
        // Generate a CSRF token if one doesn't exist
        String csrfToken = (String) session.getAttribute(CSRF_TOKEN_ATTRIBUTE);
        if (csrfToken == null) {
            csrfToken = UUID.randomUUID().toString();
            session.setAttribute(CSRF_TOKEN_ATTRIBUTE, csrfToken);
        }
        
        // Add the token to the request attributes so it's available in JSPs
        request.setAttribute(CSRF_TOKEN_ATTRIBUTE, csrfToken);
        
        // For non-GET requests, validate the CSRF token
        if (!"GET".equalsIgnoreCase(request.getMethod())) {
            // Skip CSRF validation for login and register endpoints
            String requestURI = request.getRequestURI();
            if (requestURI.endsWith("/login") || requestURI.endsWith("/register")) {
                return true;
            }
            
            String requestToken = request.getParameter(CSRF_PARAMETER_NAME);
            
            // Debug logging
            System.out.println("CSRF Validation - Session Token: " + csrfToken);
            System.out.println("CSRF Validation - Request Token: " + requestToken);
            
            // If the token is missing or doesn't match, reject the request
            if (requestToken == null || !requestToken.equals(csrfToken)) {
                // For AJAX requests, return a 403 status
                if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token validation failed");
                    return false;
                }
                
                // For regular form submissions, redirect to an error page with a clear message
                response.sendRedirect(request.getContextPath() + "/error?message=CSRF+validation+failed.+Please+try+again.");
                return false;
            }
        }
        
        return true;
    }

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) throws Exception {
        // If there's a view to be rendered, make sure it has access to the CSRF token
        if (modelAndView != null) {
            HttpSession session = request.getSession();
            String csrfToken = (String) session.getAttribute(CSRF_TOKEN_ATTRIBUTE);
            modelAndView.addObject(CSRF_TOKEN_ATTRIBUTE, csrfToken);
        }
    }
}