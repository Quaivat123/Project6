package com.javaweb.entity;

import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "accessory_order_item")
public class AccessoryOrderItemEntity extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "orderid", nullable = false)
    private AccessoryOrderEntity order;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "accessoryid")
    private AccessoryEntity accessory;

    @Column(name = "accessoryname", nullable = false)
    private String accessoryName;

    @Column(name = "category")
    private String category;

    @Column(name = "unitprice", precision = 15, scale = 2)
    private BigDecimal unitPrice;

    @Column(name = "quantity")
    private Integer quantity;

    @Column(name = "linetotal", precision = 15, scale = 2)
    private BigDecimal lineTotal;

    public AccessoryOrderEntity getOrder() {
        return order;
    }

    public void setOrder(AccessoryOrderEntity order) {
        this.order = order;
    }

    public AccessoryEntity getAccessory() {
        return accessory;
    }

    public void setAccessory(AccessoryEntity accessory) {
        this.accessory = accessory;
    }

    public String getAccessoryName() {
        return accessoryName;
    }

    public void setAccessoryName(String accessoryName) {
        this.accessoryName = accessoryName;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getLineTotal() {
        return lineTotal;
    }

    public void setLineTotal(BigDecimal lineTotal) {
        this.lineTotal = lineTotal;
    }
}
