package com.javaweb.service.impl;

import com.javaweb.entity.AccessoryEntity;
import com.javaweb.entity.AccessoryOrderEntity;
import com.javaweb.entity.AccessoryOrderItemEntity;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.AccessoryCartItemDTO;
import com.javaweb.model.dto.AccessoryCheckoutDTO;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.repository.AccessoryOrderRepository;
import com.javaweb.repository.AccessoryRepository;
import com.javaweb.repository.BuildingRepository;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Random;
import java.util.stream.Collectors;

@Service
public class AccessoryOrderService {

    @Autowired
    private AccessoryOrderRepository accessoryOrderRepository;

    @Autowired
    private AccessoryRepository accessoryRepository;

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private AccessoryCartService accessoryCartService;

    @Autowired
    private CustomerService customerService;

    @Transactional
    public String placeOrder(AccessoryCheckoutDTO checkoutDTO, List<AccessoryCartItemDTO> cartItems) {
        if (cartItems == null || cartItems.isEmpty()) {
            throw new IllegalArgumentException("Gio hang hien dang trong.");
        }

        AccessoryOrderEntity order = new AccessoryOrderEntity();
        order.setOrderCode(generateOrderCode());
        order.setCustomerName(checkoutDTO.getCustomerName());
        order.setCustomerPhone(checkoutDTO.getCustomerPhone());
        order.setCustomerEmail(checkoutDTO.getCustomerEmail());
        order.setDeliveryAddress(checkoutDTO.getDeliveryAddress());
        order.setNote(checkoutDTO.getNote());
        order.setStatus("NEW");

        if (checkoutDTO.getBuildingId() != null) {
            BuildingEntity building = buildingRepository.findById(checkoutDTO.getBuildingId()).orElse(null);
            order.setBuilding(building);
        }

        BigDecimal subtotal = cartItems.stream()
                .map(AccessoryCartItemDTO::getLineTotal)
                .filter(Objects::nonNull)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal shippingFee = accessoryCartService.calculateShipping(subtotal);
        order.setSubtotal(subtotal);
        order.setShippingFee(shippingFee);
        order.setTotalAmount(subtotal.add(shippingFee));

        List<AccessoryOrderItemEntity> items = new ArrayList<>();
        for (AccessoryCartItemDTO cartItem : cartItems) {
            AccessoryEntity accessory = accessoryRepository.findById(cartItem.getAccessoryId())
                    .orElseThrow(() -> new IllegalArgumentException("Khong tim thay phu kien: " + cartItem.getAccessoryId()));

            AccessoryOrderItemEntity item = new AccessoryOrderItemEntity();
            item.setOrder(order);
            item.setAccessory(accessory);
            item.setAccessoryName(accessory.getName());
            item.setCategory(accessory.getCategory());
            item.setUnitPrice(cartItem.getUnitPrice());
            item.setQuantity(cartItem.getQuantity());
            item.setLineTotal(cartItem.getLineTotal());
            items.add(item);

            if (accessory.getStock() != null) {
                int nextStock = Math.max(0, accessory.getStock() - cartItem.getQuantity());
                accessory.setStock(nextStock);
                if (nextStock == 0) {
                    accessory.setStatus("OUT_OF_STOCK");
                }
                accessoryRepository.save(accessory);
            }
        }

        order.setItems(items);
        accessoryOrderRepository.save(order);
        customerService.upsertLead(buildCustomerLead(checkoutDTO, cartItems, order.getBuilding()));
        return order.getOrderCode();
    }

    @Transactional(readOnly = true)
    public List<AccessoryOrderEntity> getAllOrders() {
        List<AccessoryOrderEntity> orders = accessoryOrderRepository.findAllByOrderByCreatedDateDesc();
        orders.forEach(order -> order.getItems().size());
        return orders;
    }

    @Transactional(readOnly = true)
    public List<AccessoryOrderEntity> getOrderHistoryByEmail(String customerEmail) {
        List<AccessoryOrderEntity> orders = accessoryOrderRepository.findByCustomerEmailIgnoreCaseOrderByCreatedDateDesc(customerEmail);
        orders.forEach(order -> order.getItems().size());
        return orders;
    }

    private String generateOrderCode() {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        int suffix = 100 + new Random().nextInt(900);
        return "PK-" + timestamp + "-" + suffix;
    }

    private CustomerDTO buildCustomerLead(AccessoryCheckoutDTO checkoutDTO,
                                          List<AccessoryCartItemDTO> cartItems,
                                          BuildingEntity building) {
        CustomerDTO customerDTO = new CustomerDTO();
        customerDTO.setName(checkoutDTO.getCustomerName());
        customerDTO.setCustomerPhone(checkoutDTO.getCustomerPhone());
        customerDTO.setEmail(checkoutDTO.getCustomerEmail());
        customerDTO.setStatus(customerService.getOrderStatusValue());
        customerDTO.setDemand(buildOrderDemand(checkoutDTO, cartItems, building));
        return customerDTO;
    }

    private String buildOrderDemand(AccessoryCheckoutDTO checkoutDTO,
                                    List<AccessoryCartItemDTO> cartItems,
                                    BuildingEntity building) {
        String itemSummary = cartItems.stream()
                .map(item -> item.getName() + " x" + item.getQuantity())
                .collect(Collectors.joining(", "));

        StringBuilder demand = new StringBuilder("Dat phu kien: ").append(itemSummary);

        if (building != null && StringUtils.isNotBlank(building.getName())) {
            demand.append(". Toa nha lien quan: ").append(building.getName());
        } else {
            String buildingName = cartItems.stream()
                    .map(AccessoryCartItemDTO::getBuildingName)
                    .filter(StringUtils::isNotBlank)
                    .findFirst()
                    .orElse(null);
            if (StringUtils.isNotBlank(buildingName)) {
                demand.append(". Toa nha lien quan: ").append(buildingName);
            }
        }

        if (StringUtils.isNotBlank(checkoutDTO.getDeliveryAddress())) {
            demand.append(". Dia chi giao/lap dat: ").append(checkoutDTO.getDeliveryAddress().trim());
        }
        if (StringUtils.isNotBlank(checkoutDTO.getNote())) {
            demand.append(". Ghi chu: ").append(checkoutDTO.getNote().trim());
        }
        return demand.toString();
    }
}
