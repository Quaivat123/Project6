package com.javaweb.service.impl;

import com.javaweb.entity.AccessoryEntity;
import com.javaweb.model.dto.AccessoryDTO;
import com.javaweb.model.dto.AccessorySearchRequest;
import com.javaweb.repository.AccessoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class AccessoryService {

    @Autowired
    private AccessoryRepository accessoryRepository;

    public List<AccessoryDTO> search(AccessorySearchRequest request) {
        return accessoryRepository.findAll().stream()
                .map(this::toDto)
                .filter(item -> matchesKeyword(item, request.getKeyword()))
                .filter(item -> matchesValue(item.getCategory(), request.getCategory()))
                .filter(item -> matchesValue(item.getRoom(), request.getRoom()))
                .filter(item -> request.getBuildingId() == null || Objects.equals(item.getBuildingId(), request.getBuildingId()))
                .filter(item -> request.getMinPrice() == null || (item.getPrice() != null && item.getPrice().compareTo(request.getMinPrice()) >= 0))
                .filter(item -> request.getMaxPrice() == null || (item.getPrice() != null && item.getPrice().compareTo(request.getMaxPrice()) <= 0))
                .sorted(resolveComparator(request.getSortBy()))
                .collect(Collectors.toList());
    }

    public List<AccessoryDTO> findFeatured(int limit) {
        AccessorySearchRequest request = new AccessorySearchRequest();
        request.setSortBy("featured");
        return search(request).stream().limit(limit).collect(Collectors.toList());
    }

    public List<AccessoryDTO> findByBuilding(Long buildingId, int limit) {
        AccessorySearchRequest request = new AccessorySearchRequest();
        request.setBuildingId(buildingId);
        request.setSortBy("featured");
        return search(request).stream().limit(limit).collect(Collectors.toList());
    }

    public AccessoryDTO findById(Long id) {
        return accessoryRepository.findById(id).map(this::toDto).orElse(null);
    }

    public List<String> getCategories() {
        return accessoryRepository.findAll().stream()
                .map(AccessoryEntity::getCategory)
                .filter(value -> value != null && !value.trim().isEmpty())
                .distinct()
                .sorted(String::compareToIgnoreCase)
                .collect(Collectors.toList());
    }

    public List<String> getRooms() {
        return accessoryRepository.findAll().stream()
                .map(AccessoryEntity::getRoom)
                .filter(value -> value != null && !value.trim().isEmpty())
                .distinct()
                .sorted(String::compareToIgnoreCase)
                .collect(Collectors.toList());
    }

    public AccessoryEntity getEntityById(Long id) {
        return accessoryRepository.findById(id).orElse(null);
    }

    public AccessoryDTO toDto(AccessoryEntity entity) {
        AccessoryDTO dto = new AccessoryDTO();
        dto.setId(entity.getId());
        dto.setProductCode(entity.getProductCode());
        dto.setName(entity.getName());
        dto.setCategory(entity.getCategory());
        dto.setRoom(entity.getRoom());
        dto.setPrice(entity.getPrice());
        dto.setOriginalPrice(entity.getOriginalPrice());
        dto.setShortDescription(entity.getShortDescription());
        dto.setDescription(entity.getDescription());
        dto.setImage(entity.getImage());
        dto.setStock(entity.getStock());
        dto.setUnitName(entity.getUnitName());
        dto.setFeatured(entity.getFeatured());
        dto.setStatus(entity.getStatus());
        if (entity.getBuilding() != null) {
            dto.setBuildingId(entity.getBuilding().getId());
            dto.setBuildingName(entity.getBuilding().getName());
        }
        return dto;
    }

    private boolean matchesKeyword(AccessoryDTO item, String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return true;
        }
        String normalized = keyword.toLowerCase(Locale.ROOT);
        return contains(item.getName(), normalized)
                || contains(item.getCategory(), normalized)
                || contains(item.getRoom(), normalized)
                || contains(item.getShortDescription(), normalized)
                || contains(item.getBuildingName(), normalized);
    }

    private boolean matchesValue(String actual, String expected) {
        if (expected == null || expected.trim().isEmpty()) {
            return true;
        }
        if (actual == null) {
            return false;
        }
        return actual.equalsIgnoreCase(expected);
    }

    private boolean contains(String source, String keyword) {
        return source != null && source.toLowerCase(Locale.ROOT).contains(keyword);
    }

    private Comparator<AccessoryDTO> resolveComparator(String sortBy) {
        if ("priceAsc".equalsIgnoreCase(sortBy)) {
            return Comparator.comparing(AccessoryDTO::getPrice, Comparator.nullsLast(BigDecimal::compareTo));
        }
        if ("priceDesc".equalsIgnoreCase(sortBy)) {
            return Comparator.comparing(AccessoryDTO::getPrice, Comparator.nullsLast(BigDecimal::compareTo)).reversed();
        }
        if ("newest".equalsIgnoreCase(sortBy)) {
            return Comparator.comparing(AccessoryDTO::getId, Comparator.nullsLast(Long::compareTo)).reversed();
        }
        Comparator<AccessoryDTO> featuredComparator = Comparator.comparing(AccessoryDTO::getFeatured, Comparator.nullsLast(Boolean::compareTo)).reversed();
        Comparator<AccessoryDTO> idComparator = Comparator.comparing(AccessoryDTO::getId, Comparator.nullsLast(Long::compareTo)).reversed();
        return featuredComparator.thenComparing(idComparator);
    }
}
