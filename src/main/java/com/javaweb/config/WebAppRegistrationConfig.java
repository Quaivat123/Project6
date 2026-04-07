package com.javaweb.config;

import com.javaweb.utils.ReadFileUtils;
import com.opensymphony.module.sitemesh.filter.PageFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class WebAppRegistrationConfig {

    @Bean
    public FilterRegistrationBean<PageFilter> siteMeshFilterRegistration() {
        FilterRegistrationBean<PageFilter> registration = new FilterRegistrationBean<>();
        registration.setFilter(new PageFilter());
        registration.addUrlPatterns("/*");
        registration.setName("sitemesh");
        registration.setOrder(1);
        return registration;
    }

    @Bean
    public ServletRegistrationBean<ReadFileUtils> displayImageServletRegistration() {
        ServletRegistrationBean<ReadFileUtils> registration = new ServletRegistrationBean<>(new ReadFileUtils(), "/repository/*");
        registration.setName("DisplayImage");
        registration.setLoadOnStartup(1);
        return registration;
    }
}
