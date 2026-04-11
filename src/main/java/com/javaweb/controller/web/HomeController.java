package com.javaweb.controller.web;

import com.javaweb.model.dto.UserDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import com.javaweb.service.impl.AccessoryService;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@Controller(value = "homeControllerOfWeb")
public class HomeController {

    @Autowired
    private BuildingService buildingService;

    @Autowired
    private AccessoryService accessoryService;

    @Autowired
    private IUserService userService;

    @RequestMapping(value = "/trang-chu", method = RequestMethod.GET)
    public ModelAndView homePage(BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("web/home");
        mav.addObject("modelSearch", buildingSearchRequest);

        BuildingSearchRequest featuredRequest = new BuildingSearchRequest();
        featuredRequest.setPage(1);
        featuredRequest.setMaxPageItems(6);
        mav.addObject("featuredBuildings", buildingService.findAll(featuredRequest, PageRequest.of(0, 6)));
        mav.addObject("featuredAccessories", accessoryService.findFeatured(4));
        return mav;
    }

    @GetMapping(value = "/gioi-thieu")
    public ModelAndView introducceBuiding() {
        return new ModelAndView("web/introduce");
    }

    @GetMapping(value = "/san-pham")
    public ModelAndView buidingList(BuildingSearchRequest buildingSearchRequest) {
        if (buildingSearchRequest.getPage() <= 0) {
            buildingSearchRequest.setPage(1);
        }
        buildingSearchRequest.setMaxPageItems(9);
        ModelAndView mav = new ModelAndView("/web/list");
        mav.addObject("modelSearch", buildingSearchRequest);
        mav.addObject("buildingResults",
                buildingService.findAll(buildingSearchRequest,
                        PageRequest.of(buildingSearchRequest.getPage() - 1, buildingSearchRequest.getMaxPageItems())));
        mav.addObject("resultCount", buildingService.countTotalItems(buildingSearchRequest));
        return mav;
    }

    @GetMapping(value = "/san-pham/{id}")
    public ModelAndView buildingDetail(@PathVariable Long id) {
        ModelAndView mav = new ModelAndView("/web/detail");
        mav.addObject("buildingDetail", buildingService.findDetailById(id));
        mav.addObject("relatedAccessories", accessoryService.findByBuilding(id, 4));
        return mav;
    }

    @GetMapping(value = "/tin-tuc")
    public ModelAndView news() {
        return new ModelAndView("/web/news");
    }

    @GetMapping(value = "/lien-he")
    public ModelAndView contact() {
        return new ModelAndView("/web/contact");
    }

    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public ModelAndView login() {
        return new ModelAndView("login");
    }

    @GetMapping(value = "/register")
    public ModelAndView register() {
        return new ModelAndView("register");
    }

    @PostMapping(value = "/register")
    public ModelAndView registerUser(@RequestParam("userName") String userName,
            @RequestParam("fullName") String fullName,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword) {
        if (StringUtils.isBlank(userName) || StringUtils.isBlank(fullName) || StringUtils.isBlank(password)) {
            return new ModelAndView("redirect:/register?error=missing");
        }
        if (!password.equals(confirmPassword)) {
            return new ModelAndView("redirect:/register?error=confirm");
        }
        if (password.length() < 6) {
            return new ModelAndView("redirect:/register?error=weak");
        }
        try {
            UserDTO newUser = new UserDTO();
            newUser.setUserName(userName.trim());
            newUser.setFullName(fullName.trim());
            newUser.setPassword(password);
            newUser.setRoleCode("STAFF");
            userService.insert(newUser);
            return new ModelAndView("redirect:/login?registered");
        } catch (IllegalArgumentException ex) {
            return new ModelAndView("redirect:/register?error=exists");
        } catch (Exception ex) {
            // Log the actual error for debugging
            ex.printStackTrace();
            return new ModelAndView("redirect:/register?error=system");
        }
    }

    @RequestMapping(value = "/access-denied", method = RequestMethod.GET)
    public ModelAndView accessDenied() {
        return new ModelAndView("redirect:/login?accessDenied");
    }

    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public ModelAndView logout(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null) {
            new SecurityContextLogoutHandler().logout(request, response, auth);
        }
        return new ModelAndView("redirect:/trang-chu");
    }
}
