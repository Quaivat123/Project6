package com.javaweb.controller.web;

import com.javaweb.model.dto.AccessoryCartItemDTO;
import com.javaweb.model.dto.AccessoryCheckoutDTO;
import com.javaweb.model.dto.AccessoryDTO;
import com.javaweb.model.dto.AccessorySearchRequest;
import com.javaweb.service.BuildingService;
import com.javaweb.service.impl.AccessoryCartService;
import com.javaweb.service.impl.AccessoryOrderService;
import com.javaweb.service.impl.AccessoryService;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;

@Controller(value = "accessoryControllerOfWeb")
public class AccessoryController {

    @Autowired
    private AccessoryService accessoryService;

    @Autowired
    private AccessoryCartService accessoryCartService;

    @Autowired
    private AccessoryOrderService accessoryOrderService;

    @Autowired
    private BuildingService buildingService;

    @GetMapping("/phu-kien")
    public ModelAndView accessoryList(@ModelAttribute("filter") AccessorySearchRequest filter) {
        ModelAndView mav = new ModelAndView("web/accessories");
        mav.addObject("accessories", accessoryService.search(filter));
        mav.addObject("categories", accessoryService.getCategories());
        mav.addObject("rooms", accessoryService.getRooms());
        mav.addObject("buildingOptions", buildingService.getBuildingOptions());
        return mav;
    }

    @GetMapping("/phu-kien/{id}")
    public ModelAndView accessoryDetail(@PathVariable Long id) {
        ModelAndView mav = new ModelAndView("web/accessory-detail");
        AccessoryDTO accessory = accessoryService.findById(id);
        mav.addObject("accessory", accessory);
        mav.addObject("relatedAccessories", accessory != null && accessory.getBuildingId() != null
                ? accessoryService.findByBuilding(accessory.getBuildingId(), 4)
                : accessoryService.findFeatured(4));
        return mav;
    }

    @PostMapping("/phu-kien/gio-hang/them")
    public String addToCart(@RequestParam Long accessoryId,
                            @RequestParam(required = false) Integer quantity,
                            @RequestParam(defaultValue = "/phu-kien") String redirectUrl,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        boolean added = accessoryCartService.addToCart(accessoryId, quantity, session);
        redirectAttributes.addFlashAttribute("cartMessage", added ? "Đã thêm phụ kiện vào giỏ hàng." : "Sản phẩm đang hết hàng.");
        return "redirect:" + redirectUrl;
    }

    @GetMapping("/phu-kien/gio-hang")
    public ModelAndView cartPage(HttpSession session) {
        ModelAndView mav = new ModelAndView("web/cart");
        mav.addObject("checkoutForm", new AccessoryCheckoutDTO());
        mav.addObject("buildingOptions", buildingService.getBuildingOptions());
        return populateCart(mav, session);
    }

    @PostMapping("/phu-kien/gio-hang/cap-nhat")
    public String updateCart(@RequestParam(value = "accessoryId", required = false) List<Long> accessoryIds,
                             @RequestParam(value = "quantity", required = false) List<Integer> quantities,
                             HttpSession session,
                             RedirectAttributes redirectAttributes) {
        accessoryCartService.updateCart(accessoryIds == null ? Collections.emptyList() : accessoryIds,
                quantities == null ? Collections.emptyList() : quantities,
                session);
        redirectAttributes.addFlashAttribute("cartMessage", "Đã cập nhật số lượng trong giỏ hàng.");
        return "redirect:/phu-kien/gio-hang";
    }

    @PostMapping("/phu-kien/gio-hang/xoa")
    public String removeItem(@RequestParam("removeAccessoryId") Long accessoryId, HttpSession session, RedirectAttributes redirectAttributes) {
        accessoryCartService.removeItem(accessoryId, session);
        redirectAttributes.addFlashAttribute("cartMessage", "Đã xóa phụ kiện khỏi giỏ hàng.");
        return "redirect:/phu-kien/gio-hang";
    }

    @PostMapping("/phu-kien/gio-hang/xoa-tat-ca")
    public String clearCart(HttpSession session, RedirectAttributes redirectAttributes) {
        accessoryCartService.clearCart(session);
        redirectAttributes.addFlashAttribute("cartMessage", "Đã làm trống giỏ hàng.");
        return "redirect:/phu-kien/gio-hang";
    }

    @PostMapping("/phu-kien/dat-hang")
    public String checkout(@ModelAttribute("checkoutForm") AccessoryCheckoutDTO checkoutForm,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        List<AccessoryCartItemDTO> cartItems = accessoryCartService.getCart(session);
        if (cartItems.isEmpty()) {
            redirectAttributes.addFlashAttribute("cartMessage", "Giỏ hàng đang trống, chưa thể đặt hàng.");
            return "redirect:/phu-kien/gio-hang";
        }
        String orderCode = accessoryOrderService.placeOrder(checkoutForm, cartItems);
        accessoryCartService.clearCart(session);
        return "redirect:/phu-kien/dat-hang-thanh-cong?orderCode=" + orderCode;
    }

    @GetMapping("/phu-kien/dat-hang-thanh-cong")
    public ModelAndView successPage(@RequestParam String orderCode) {
        ModelAndView mav = new ModelAndView("web/order-success");
        mav.addObject("orderCode", orderCode);
        return mav;
    }

    @GetMapping("/phu-kien/lich-su-mua-hang")
    public ModelAndView orderHistory(@RequestParam(value = "email", required = false) String email) {
        ModelAndView mav = new ModelAndView("web/order-history");
        if (StringUtils.isBlank(email)) {
            mav.addObject("orders", accessoryOrderService.getAllOrders());
        } else {
            mav.addObject("orders", accessoryOrderService.getOrderHistoryByEmail(email.trim()));
        }
        mav.addObject("email", email);
        return mav;
    }

    private ModelAndView populateCart(ModelAndView mav, HttpSession session) {
        BigDecimal subtotal = accessoryCartService.getSubtotal(session);
        mav.addObject("cartItems", accessoryCartService.getCart(session));
        mav.addObject("cartSubtotal", subtotal);
        mav.addObject("shippingFee", accessoryCartService.calculateShipping(subtotal));
        mav.addObject("grandTotal", accessoryCartService.getGrandTotal(session));
        return mav;
    }
}
