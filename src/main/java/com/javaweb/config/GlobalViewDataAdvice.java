package com.javaweb.config;

import com.javaweb.enums.District;
import com.javaweb.enums.TypeCode;
import com.javaweb.service.impl.AccessoryCartService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import javax.servlet.http.HttpSession;
import java.util.Map;

@ControllerAdvice(annotations = Controller.class)
public class GlobalViewDataAdvice {

    @Autowired
    private AccessoryCartService accessoryCartService;

    @ModelAttribute("districts")
    public Map<String, String> districts() {
        return District.type();
    }

    @ModelAttribute("typeCodes")
    public Map<String, String> typeCodes() {
        return TypeCode.type();
    }

    @ModelAttribute("cartCount")
    public int cartCount(HttpSession session) {
        return accessoryCartService.getTotalQuantity(session);
    }
}
