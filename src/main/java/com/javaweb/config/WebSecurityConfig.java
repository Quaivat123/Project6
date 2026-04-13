package com.javaweb.config;

import com.javaweb.security.CustomSuccessHandler;
import com.javaweb.service.impl.CustomUserDetailService;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.http.HttpMethod;

@Configuration
@EnableWebSecurity
public class WebSecurityConfig extends WebSecurityConfigurerAdapter {

    @Bean
    public UserDetailsService userDetailsService() {
        return new CustomUserDetailService();
    }

    @Bean
    public BCryptPasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();
        authProvider.setUserDetailsService(userDetailsService());
        authProvider.setPasswordEncoder(passwordEncoder());
        return authProvider;
    }

    @Override
    protected void configure(AuthenticationManagerBuilder auth) {
        auth.authenticationProvider(authenticationProvider());
    }

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http.csrf().disable()
                .authorizeRequests()
            .antMatchers("/phu-kien/gio-hang/**", "/phu-kien/dat-hang/**", "/phu-kien/lich-su-mua-hang").authenticated()
                .antMatchers(
                        "/",
                        "/login",
                        "/register",
                        "/resource/**",
                        "/css/**",
                        "/js/**",
                        "/img/**",
                        "/images/**",
                        "/web/**",
                        "/login/**",
                        "/register/**",
                        "/admin/assets/**",
                        "/admin/js/**",
                        "/admin/css/**",
                        "/admin/font/**",
                        "/admin/font-awesome/**",
                        "/admin/paging/**",
                        "/admin/sweetalert/**",
                        "/trang-chu",
                        "/gioi-thieu",
                        "/san-pham/**",
                        "/phu-kien",
                        "/phu-kien/*",
                        "/tin-tuc",
                        "/lien-he")
                .permitAll()
                // .antMatchers("/admin/building-edit").hasAnyRole("MANAGER")
                .antMatchers("/admin/user-list", "/admin/user-edit", "/admin/user-edit-*").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.POST, "/api/user").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.PUT, "/api/user/*").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.PUT, "/api/user/password/*/reset").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.DELETE, "/api/user").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers("/admin/customer-edit", "/admin/customer-edit-*").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.POST, "/api/customer").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.PUT, "/api/customer/*").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers(HttpMethod.DELETE, "/api/customer").hasAnyRole("MANAGER", "ADMIN")
                .antMatchers("/api/**").hasAnyRole("MANAGER", "STAFF", "ADMIN")
                .antMatchers("/admin/**").hasAnyRole("MANAGER", "STAFF", "ADMIN")
                .and()
                .formLogin().loginPage("/login").usernameParameter("j_username").passwordParameter("j_password")
                .permitAll()
                .loginProcessingUrl("/j_spring_security_check")
                .successHandler(myAuthenticationSuccessHandler())
                .failureUrl("/login?incorrectAccount").and()
                .logout().logoutUrl("/logout").deleteCookies("JSESSIONID")
                .and().exceptionHandling().accessDeniedPage("/admin/access-denied").and()
                .sessionManagement().maximumSessions(1).expiredUrl("/login?sessionTimeout");
    }

    @Bean
    public AuthenticationSuccessHandler myAuthenticationSuccessHandler() {
        return new CustomSuccessHandler();
    }
}
