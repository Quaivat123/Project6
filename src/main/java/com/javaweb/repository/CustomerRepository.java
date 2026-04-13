package com.javaweb.repository;

import com.javaweb.entity.CustomerEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface CustomerRepository extends JpaRepository<CustomerEntity, Long> {
    List<CustomerEntity> findAllByOrderByCreatedDateDesc();
    Optional<CustomerEntity> findFirstByPhone(String phone);
    Optional<CustomerEntity> findFirstByEmailIgnoreCase(String email);
}
