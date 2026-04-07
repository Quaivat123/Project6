package com.javaweb.service.impl;

import com.javaweb.model.dto.AccessoryCartItemDTO;
import com.javaweb.model.dto.AccessoryDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

@Service
public class AccessoryCartService {

    public static final String CART_SESSION_KEY = "ACCESSORY_CART";

    @Autowired
    private AccessoryService accessoryService;

    @SuppressWarnings("unchecked")
    public List<AccessoryCartItemDTO> getCart(HttpSession session) {
        Object data = session.getAttribute(CART_SESSION_KEY);
        if (data instanceof List) {
            return (List<AccessoryCartItemDTO>) data;
        }
        List<AccessoryCartItemDTO> cart = new ArrayList<>();
        session.setAttribute(CART_SESSION_KEY, cart);
        return cart;
    }

    public boolean addToCart(Long accessoryId, Integer quantity, HttpSession session) {
        AccessoryDTO accessory = accessoryService.findById(accessoryId);
        if (accessory == null || accessory.getStock() == null || accessory.getStock() <= 0) {
            return false;
        }
        int safeQuantity = quantity == null || quantity <= 0 ? 1 : quantity;
        List<AccessoryCartItemDTO> cart = getCart(session);
        for (AccessoryCartItemDTO item : cart) {
            if (Objects.equals(item.getAccessoryId(), accessoryId)) {
                int nextQuantity = Math.min(item.getQuantity() + safeQuantity, accessory.getStock());
                item.setQuantity(nextQuantity);
                item.setAvailableStock(accessory.getStock());
                item.setUnitPrice(accessory.getPrice());
                item.setLineTotal(accessory.getPrice().multiply(BigDecimal.valueOf(nextQuantity)));
                session.setAttribute(CART_SESSION_KEY, cart);
                return true;
            }
        }
        AccessoryCartItemDTO cartItem = new AccessoryCartItemDTO();
        cartItem.setAccessoryId(accessory.getId());
        cartItem.setProductCode(accessory.getProductCode());
        cartItem.setName(accessory.getName());
        cartItem.setCategory(accessory.getCategory());
        cartItem.setRoom(accessory.getRoom());
        cartItem.setImage(accessory.getImage());
        cartItem.setBuildingName(accessory.getBuildingName());
        cartItem.setAvailableStock(accessory.getStock());
        cartItem.setQuantity(Math.min(safeQuantity, accessory.getStock()));
        cartItem.setUnitPrice(accessory.getPrice());
        cartItem.setLineTotal(accessory.getPrice().multiply(BigDecimal.valueOf(cartItem.getQuantity())));
        cart.add(cartItem);
        session.setAttribute(CART_SESSION_KEY, cart);
        return true;
    }

    public void updateCart(List<Long> accessoryIds, List<Integer> quantities, HttpSession session) {
        if (accessoryIds == null || quantities == null) {
            return;
        }
        for (int index = 0; index < accessoryIds.size() && index < quantities.size(); index++) {
            updateQuantity(accessoryIds.get(index), quantities.get(index), session);
        }
        cleanup(session);
    }

    public void updateQuantity(Long accessoryId, Integer quantity, HttpSession session) {
        List<AccessoryCartItemDTO> cart = getCart(session);
        Iterator<AccessoryCartItemDTO> iterator = cart.iterator();
        while (iterator.hasNext()) {
            AccessoryCartItemDTO item = iterator.next();
            if (Objects.equals(item.getAccessoryId(), accessoryId)) {
                if (quantity == null || quantity <= 0) {
                    iterator.remove();
                    break;
                }
                int maxStock = item.getAvailableStock() == null ? quantity : item.getAvailableStock();
                int safeQuantity = Math.min(quantity, Math.max(maxStock, 1));
                item.setQuantity(safeQuantity);
                item.setLineTotal(item.getUnitPrice().multiply(BigDecimal.valueOf(safeQuantity)));
                break;
            }
        }
        session.setAttribute(CART_SESSION_KEY, cart);
    }

    public void removeItem(Long accessoryId, HttpSession session) {
        List<AccessoryCartItemDTO> cart = getCart(session);
        cart.removeIf(item -> Objects.equals(item.getAccessoryId(), accessoryId));
        session.setAttribute(CART_SESSION_KEY, cart);
    }

    public void clearCart(HttpSession session) {
        session.setAttribute(CART_SESSION_KEY, new ArrayList<AccessoryCartItemDTO>());
    }

    public int getTotalQuantity(HttpSession session) {
        return getCart(session).stream()
                .map(AccessoryCartItemDTO::getQuantity)
                .filter(Objects::nonNull)
                .mapToInt(Integer::intValue)
                .sum();
    }

    public BigDecimal getSubtotal(HttpSession session) {
        return getCart(session).stream()
                .map(AccessoryCartItemDTO::getLineTotal)
                .filter(Objects::nonNull)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal calculateShipping(BigDecimal subtotal) {
        if (subtotal == null || subtotal.compareTo(BigDecimal.ZERO) <= 0) {
            return BigDecimal.ZERO;
        }
        if (subtotal.compareTo(BigDecimal.valueOf(20000000L)) >= 0) {
            return BigDecimal.ZERO;
        }
        return BigDecimal.valueOf(300000L);
    }

    public BigDecimal getGrandTotal(HttpSession session) {
        BigDecimal subtotal = getSubtotal(session);
        return subtotal.add(calculateShipping(subtotal));
    }

    public void cleanup(HttpSession session) {
        List<AccessoryCartItemDTO> cart = getCart(session);
        cart.removeIf(item -> item.getQuantity() == null || item.getQuantity() <= 0);
        session.setAttribute(CART_SESSION_KEY, cart);
    }
}
