package com.javaweb.config;

import com.opensymphony.module.sitemesh.filter.PageFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SiteMeshConfig {

    @Bean
    public FilterRegistrationBean<PageFilter> siteMeshFilter() {
        FilterRegistrationBean<PageFilter> registration = new FilterRegistrationBean<>();
        registration.setFilter(new PageFilter());
        registration.addUrlPatterns("/*");
        registration.setName("sitemesh");
        registration.setOrder(1);
        return registration;
    }
}