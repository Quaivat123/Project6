package com.javaweb.repository;

import com.javaweb.entity.RentAreaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface RentAreaRepository extends JpaRepository<RentAreaEntity, Long> {
    void deleteByIdIn(List<Long> ids);
    List<RentAreaEntity> findByBuilding_Id(Long buildingId);
    List<RentAreaEntity> findByBuilding_IdIn(List<Long> buildingIds);
}
