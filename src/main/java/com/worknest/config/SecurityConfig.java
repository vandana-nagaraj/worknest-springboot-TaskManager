package com.worknest.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class SecurityConfig implements WebMvcConfigurer {

    @Bean
    public CsrfInterceptor csrfInterceptor() {
        return new CsrfInterceptor();
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // Allow public access to static resources and welcome page
        registry.addInterceptor(csrfInterceptor())
            .excludePathPatterns(
                "/",
                "/index*",
                "/static/**",
                "/css/**",
                "/js/**",
                "/images/**",
                "/webjars/**"
            );
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler(
            "/static/**",
            "/css/**",
            "/js/**",
            "/images/**",
            "/webjars/**"
        ).addResourceLocations(
            "classpath:/static/",
            "classpath:/static/css/",
            "classpath:/static/js/",
            "classpath:/static/images/"
        );
    }
}