package com.javaweb.controller.admin;

import com.javaweb.service.impl.StaffOverviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "staffControllerOfAdmin")
public class StaffController {

    @Autowired
    private StaffOverviewService staffOverviewService;

    @GetMapping("/admin/staff-overview")
    public ModelAndView staffOverview() {
        ModelAndView mav = new ModelAndView("/admin/staff/overview");
        mav.addObject("staffAssignments", staffOverviewService.findAllStaffAssignments());
        return mav;
    }
}
