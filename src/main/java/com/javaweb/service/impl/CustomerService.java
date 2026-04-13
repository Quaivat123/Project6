package com.javaweb.service.impl;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.CustomerDTO;
import com.javaweb.repository.CustomerRepository;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityNotFoundException;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class CustomerService {

    private static final String STATUS_ORDER = "Khach dat phu kien";
    private static final String STATUS_CONSULTATION = "Yeu cau tu van";

    @Autowired
    private CustomerRepository customerRepository;

    public List<CustomerDTO> findAll() {
        return customerRepository.findAllByOrderByCreatedDateDesc().stream()
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    public CustomerDTO findById(Long id) {
        CustomerEntity entity = customerRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Khong tim thay khach hang voi ID: " + id));
        return toDto(entity);
    }

    @Transactional
    public CustomerDTO save(CustomerDTO dto) {
        if (dto == null || StringUtils.isBlank(dto.getName()) || StringUtils.isBlank(dto.getCustomerPhone())) {
            throw new IllegalArgumentException("Ten khach hang va so dien thoai la bat buoc.");
        }

        CustomerEntity entity;
        if (dto.getId() != null) {
            entity = customerRepository.findById(dto.getId())
                    .orElseThrow(() -> new EntityNotFoundException("Khong tim thay khach hang voi ID: " + dto.getId()));
        } else {
            entity = new CustomerEntity();
            entity.setActive(true);
        }

        entity.setFullName(dto.getName().trim());
        entity.setPhone(dto.getCustomerPhone().trim());
        entity.setEmail(StringUtils.trimToNull(dto.getEmail()));
        entity.setCompanyName(StringUtils.trimToNull(dto.getCompanyName()));
        entity.setDemand(StringUtils.trimToNull(dto.getDemand()));
        entity.setStatus(StringUtils.trimToNull(dto.getStatus()));

        CustomerEntity saved = customerRepository.save(entity);
        return toDto(saved);
    }

    @Transactional
    public CustomerDTO upsertLead(CustomerDTO dto) {
        if (dto == null || StringUtils.isBlank(dto.getName()) || StringUtils.isBlank(dto.getCustomerPhone())) {
            throw new IllegalArgumentException("Ten khach hang va so dien thoai la bat buoc.");
        }

        String phone = dto.getCustomerPhone().trim();
        String email = StringUtils.trimToNull(dto.getEmail());

        CustomerEntity entity = findExistingCustomer(phone, email).orElseGet(CustomerEntity::new);
        if (entity.getActive() == null) {
            entity.setActive(true);
        }

        entity.setFullName(dto.getName().trim());
        entity.setPhone(phone);

        if (StringUtils.isNotBlank(email) || StringUtils.isBlank(entity.getEmail())) {
            entity.setEmail(email);
        }

        if (StringUtils.isNotBlank(dto.getCompanyName()) || StringUtils.isBlank(entity.getCompanyName())) {
            entity.setCompanyName(StringUtils.trimToNull(dto.getCompanyName()));
        }

        entity.setDemand(mergeDemand(entity.getDemand(), dto.getDemand()));
        entity.setStatus(resolveLeadStatus(entity.getStatus(), dto.getStatus()));
        entity.setActive(true);

        return toDto(customerRepository.save(entity));
    }

    @Transactional
    public void delete(long[] ids) {
        for (long id : ids) {
            customerRepository.findById(id).ifPresent(entity -> {
                entity.setActive(false);
                customerRepository.save(entity);
            });
        }
    }

    public String getOrderStatusValue() {
        return STATUS_ORDER;
    }

    public String getConsultationStatusValue() {
        return STATUS_CONSULTATION;
    }

    private CustomerDTO toDto(CustomerEntity entity) {
        CustomerDTO dto = new CustomerDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getFullName());
        dto.setCustomerPhone(entity.getPhone());
        dto.setEmail(entity.getEmail());
        dto.setCompanyName(entity.getCompanyName());
        dto.setDemand(entity.getDemand());
        dto.setStatus(entity.getStatus() != null ? entity.getStatus() : (Boolean.TRUE.equals(entity.getActive()) ? "Dang cham soc" : "Ngung theo doi"));
        String staffs = entity.getStaffs().stream()
                .map(UserEntity::getFullName)
                .collect(Collectors.joining(", "));
        dto.setManagementStaff(staffs.isEmpty() ? "Chua phan cong" : staffs);
        return dto;
    }

    private Optional<CustomerEntity> findExistingCustomer(String phone, String email) {
        Optional<CustomerEntity> byPhone = customerRepository.findFirstByPhone(phone);
        if (byPhone.isPresent()) {
            return byPhone;
        }
        if (StringUtils.isNotBlank(email)) {
            return customerRepository.findFirstByEmailIgnoreCase(email);
        }
        return Optional.empty();
    }

    private String mergeDemand(String currentDemand, String newDemand) {
        String trimmedNewDemand = StringUtils.trimToNull(newDemand);
        if (trimmedNewDemand == null) {
            return StringUtils.trimToNull(currentDemand);
        }

        String trimmedCurrentDemand = StringUtils.trimToNull(currentDemand);
        if (trimmedCurrentDemand == null) {
            return trimmedNewDemand;
        }
        if (trimmedCurrentDemand.contains(trimmedNewDemand)) {
            return trimmedCurrentDemand;
        }
        return trimmedCurrentDemand + " | " + trimmedNewDemand;
    }

    private String resolveLeadStatus(String currentStatus, String newStatus) {
        String trimmedNewStatus = StringUtils.trimToNull(newStatus);
        if (trimmedNewStatus == null) {
            return StringUtils.trimToNull(currentStatus);
        }

        String trimmedCurrentStatus = StringUtils.trimToNull(currentStatus);
        if (trimmedCurrentStatus == null || isAutoStatus(trimmedCurrentStatus)) {
            return trimmedNewStatus;
        }
        return trimmedCurrentStatus;
    }

    private boolean isAutoStatus(String status) {
        return STATUS_ORDER.equalsIgnoreCase(status) || STATUS_CONSULTATION.equalsIgnoreCase(status);
    }
}
