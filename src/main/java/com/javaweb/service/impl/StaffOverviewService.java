package com.javaweb.service.impl;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.response.StaffOverviewDTO;
import com.javaweb.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class StaffOverviewService {

    @Autowired
    private UserRepository userRepository;

    public List<StaffOverviewDTO> findAllStaffAssignments() {
        return userRepository.findByStatusAndRoles_Code(1, "STAFF").stream()
                .sorted(Comparator.comparing(UserEntity::getFullName, Comparator.nullsLast(String::compareToIgnoreCase)))
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    private StaffOverviewDTO toDto(UserEntity entity) {
        StaffOverviewDTO dto = new StaffOverviewDTO();
        dto.setStaffId(entity.getId());
        dto.setUserName(entity.getUserName());
        dto.setFullName(entity.getFullName());
        dto.setEmail(entity.getEmail());
        dto.setBuildingCount(entity.getBuildingEntities().size());
        dto.setCustomerCount(entity.getCustomerEntities().size());
        dto.setBuildingNames(entity.getBuildingEntities().stream()
                .map(BuildingEntity::getName)
                .collect(Collectors.joining(", ")));
        dto.setCustomerNames(entity.getCustomerEntities().stream()
                .map(CustomerEntity::getFullName)
                .collect(Collectors.joining(", ")));
        return dto;
    }
}
