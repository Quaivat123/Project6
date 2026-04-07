package com.javaweb.service.impl;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class CustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    public List<CustomerDTO> findAll() {
        return customerRepository.findAllByOrderByCreatedDateDesc().stream()
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    private CustomerDTO toDto(CustomerEntity entity) {
        CustomerDTO dto = new CustomerDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getFullName());
        dto.setCustomerPhone(entity.getPhone());
        dto.setEmail(entity.getEmail());
        dto.setCompanyName(entity.getCompanyName());
        dto.setDemand(entity.getDemand());
        dto.setStatus(entity.getStatus() != null ? entity.getStatus() : (Boolean.TRUE.equals(entity.getActive()) ? "Đang chăm sóc" : "Ngưng theo dõi"));
        String staffs = entity.getStaffs().stream()
                .map(UserEntity::getFullName)
                .collect(Collectors.joining(", "));
        dto.setManagementStaff(staffs.isEmpty() ? "Chưa phân công" : staffs);
        return dto;
    }
}
