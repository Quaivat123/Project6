package com.javaweb.controller.admin;

import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.service.impl.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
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

    @GetMapping("/admin/customer-edit")
    public ModelAndView customerAdd() {
        ModelAndView mav = new ModelAndView("/admin/customer/edit");
        mav.addObject("model", new CustomerDTO());
        return mav;
    }

    @GetMapping("/admin/customer-edit-{id}")
    public ModelAndView customerEdit(@PathVariable("id") Long id) {
        ModelAndView mav = new ModelAndView("/admin/customer/edit");
        mav.addObject("model", customerService.findById(id));
        return mav;
    }
}
