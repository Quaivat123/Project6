package com.javaweb.repository;

import com.javaweb.entity.AccessoryEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AccessoryRepository extends JpaRepository<AccessoryEntity, Long> {
}
