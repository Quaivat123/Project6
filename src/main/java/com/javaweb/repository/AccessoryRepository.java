package com.javaweb.repository;

import com.javaweb.entity.AccessoryEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AccessoryRepository extends JpaRepository<AccessoryEntity, Long> {
    List<AccessoryEntity> findByBuilding_IdIn(List<Long> buildingIds);
}
