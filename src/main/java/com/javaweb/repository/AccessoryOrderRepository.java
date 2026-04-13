package com.javaweb.repository;

import com.javaweb.entity.AccessoryOrderEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AccessoryOrderRepository extends JpaRepository<AccessoryOrderEntity, Long> {
    List<AccessoryOrderEntity> findAllByOrderByCreatedDateDesc();
    List<AccessoryOrderEntity> findByCustomerEmailIgnoreCaseOrderByCreatedDateDesc(String customerEmail);
    List<AccessoryOrderEntity> findByBuilding_IdIn(List<Long> buildingIds);
}
