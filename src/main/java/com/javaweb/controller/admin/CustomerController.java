package com.javaweb.controller.admin;

import com.javaweb.service.impl.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "customerControllerOfAdmin")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    @GetMapping("/admin/customer-list")
    public ModelAndView customerList() {
        ModelAndView mav = new ModelAndView("/admin/customer/list");
        mav.addObject("customers", customerService.findAll());
        return mav;
    }
}
