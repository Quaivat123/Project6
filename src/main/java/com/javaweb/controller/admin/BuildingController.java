package com.javaweb.controller.admin;


import com.javaweb.enums.District;
import com.javaweb.enums.TypeCode;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;

import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

@Controller(value = "buildingControllerOfAdmin")
public class BuildingController {

    @Autowired
    private IUserService userService;

    @Autowired
    private BuildingService buildingService;

    @RequestMapping(value = "/admin/building-list", method = RequestMethod.GET)
    public ModelAndView buildingList(@ModelAttribute BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        buildingSearchRequest.setPage(resolveCurrentPage(request, buildingSearchRequest.getPage()));
        ModelAndView mav = new ModelAndView("/admin/building/list");
        mav.addObject("modelSearch", buildingSearchRequest);
        // xu ly DB
        List<BuildingSearchResponse> responseList = buildingService.findAll(buildingSearchRequest, PageRequest.of(buildingSearchRequest.getPage() - 1, buildingSearchRequest.getMaxPageItems()));
        BuildingSearchResponse buildingSearchResponse = new BuildingSearchResponse();
        int totalItems = buildingService.countTotalItems(buildingSearchRequest);
        buildingSearchResponse.setListResult(responseList);
        buildingSearchResponse.setTotalItems(totalItems);
        buildingSearchResponse.setPage(buildingSearchRequest.getPage());
        buildingSearchResponse.setMaxPageItems(buildingSearchRequest.getMaxPageItems());
        mav.addObject("buildingList", buildingSearchResponse);
        mav.addObject("listStaffs", userService.getStaffs());
        mav.addObject("districts", District.type());
        mav.addObject("typeCodes", TypeCode.type());
        return mav;
    }


    @RequestMapping(value = "/admin/building-edit", method = RequestMethod.GET)
    public ModelAndView buildingEdit(@ModelAttribute("buildingEdit") BuildingDTO buildingDTO, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("/admin/building/edit");
        mav.addObject("districts", District.type());
        mav.addObject("typeCodes", TypeCode.type());
        return mav;
    }

    @RequestMapping(value = "/admin/building-edit-{id}", method = RequestMethod.GET)
    public ModelAndView buildingEdit(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("/admin/building/edit");
        mav.addObject("buildingEdit", buildingService.findById(id));
        mav.addObject("districts", District.type());
        mav.addObject("typeCodes", TypeCode.type());

        return mav;
    }

    private int resolveCurrentPage(HttpServletRequest request, int fallbackPage) {
        String explicitPage = request.getParameter("page");
        if (explicitPage != null && !explicitPage.trim().isEmpty()) {
            try {
                return Math.max(Integer.parseInt(explicitPage.trim()), 1);
            } catch (NumberFormatException ignored) {
            }
        }

        Pattern displayTagPagePattern = Pattern.compile("^d-\\d+-p$");
        for (Map.Entry<String, String[]> entry : request.getParameterMap().entrySet()) {
            if (!displayTagPagePattern.matcher(entry.getKey()).matches()) {
                continue;
            }
            String[] values = entry.getValue();
            if (values == null || values.length == 0 || values[0] == null || values[0].trim().isEmpty()) {
                continue;
            }
            try {
                return Math.max(Integer.parseInt(values[0].trim()), 1);
            } catch (NumberFormatException ignored) {
            }
        }
        return Math.max(fallbackPage, 1);
    }
}
