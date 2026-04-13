package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.entity.AccessoryEntity;
import com.javaweb.entity.AccessoryOrderEntity;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.enums.District;
import com.javaweb.enums.TypeCode;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingDetailResponse;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.AccessoryOrderRepository;
import com.javaweb.repository.AccessoryRepository;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityNotFoundException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class BuildingServiceImpl implements BuildingService {

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private RentAreaRepository rentAreaRepository;

    @Autowired
    private AccessoryRepository accessoryRepository;

    @Autowired
    private AccessoryOrderRepository accessoryOrderRepository;

    @Autowired
    private BuildingSearchBuilderConverter buildingSearchBuilderConverter;

    @Autowired
    private BuildingConverter buildingConverter;

    @Override
    @Transactional
    public BuildingDTO save(BuildingDTO buildingDTO) {
        if (buildingDTO == null || StringUtils.isBlank(buildingDTO.getName()) || StringUtils.isBlank(buildingDTO.getDistrict())) {
            throw new IllegalArgumentException("Ten toa nha va quan la bat buoc.");
        }

        BuildingEntity entity;
        if (buildingDTO.getId() != null) {
            entity = buildingRepository.findById(buildingDTO.getId())
                    .orElseThrow(() -> new EntityNotFoundException("Khong tim thay toa nha voi ID: " + buildingDTO.getId()));
        } else {
            entity = new BuildingEntity();
        }

        entity.setName(buildingDTO.getName().trim());
        entity.setDistrict(buildingDTO.getDistrict());
        entity.setWard(StringUtils.trimToNull(buildingDTO.getWard()));
        entity.setStreet(StringUtils.trimToNull(buildingDTO.getStreet()));
        entity.setStructure(StringUtils.trimToNull(buildingDTO.getStructure()));
        entity.setNumberOfBasement(toInteger(buildingDTO.getNumberOfBasement()));
        entity.setFloorArea(toInteger(buildingDTO.getFloorArea()));
        entity.setDirection(StringUtils.trimToNull(buildingDTO.getDirection()));
        entity.setLevel(StringUtils.trimToNull(buildingDTO.getLevel()));
        entity.setRentPrice(toInteger(buildingDTO.getRentPrice()));
        entity.setRentPriceDescription(StringUtils.trimToNull(buildingDTO.getRentPriceDescription()));
        entity.setServiceFee(StringUtils.trimToNull(buildingDTO.getServiceFee()));
        entity.setCarFee(StringUtils.trimToNull(buildingDTO.getCarFee()));
        entity.setOvertimeFee(StringUtils.trimToNull(buildingDTO.getOvertimeFee()));
        entity.setElectricityFee(StringUtils.trimToNull(buildingDTO.getElectricityFee()));
        entity.setDeposit(StringUtils.trimToNull(buildingDTO.getDeposit()));
        entity.setPayment(StringUtils.trimToNull(buildingDTO.getPayment()));
        entity.setRentTime(StringUtils.trimToNull(buildingDTO.getRentTime()));
        entity.setDecorationTime(StringUtils.trimToNull(buildingDTO.getDecorationTime()));
        entity.setManagerName(StringUtils.trimToNull(buildingDTO.getManagerName()));
        entity.setManagerPhone(StringUtils.trimToNull(buildingDTO.getManagerPhone()));
        entity.setBrokerageFee(toLong(buildingDTO.getBrokerageFee()));
        entity.setType(joinTypeCodes(buildingDTO.getTypeCode()));
        entity.setNote(StringUtils.trimToNull(buildingDTO.getNote()));
        entity.setAvatar(StringUtils.trimToNull(buildingDTO.getImage()));

        BuildingEntity savedEntity = buildingRepository.save(entity);
        syncRentAreas(savedEntity, buildingDTO.getRentArea());
        return findById(savedEntity.getId());
    }

    @Override
    public BuildingDTO findById(Long id) {
        BuildingEntity entity = buildingRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Khong tim thay toa nha voi ID: " + id));

        BuildingDTO dto = new BuildingDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getName());
        dto.setDistrict(entity.getDistrict());
        dto.setWard(entity.getWard());
        dto.setStreet(entity.getStreet());
        dto.setStructure(entity.getStructure());
        dto.setNumberOfBasement(toLong(entity.getNumberOfBasement()));
        dto.setFloorArea(toLong(entity.getFloorArea()));
        dto.setDirection(entity.getDirection());
        dto.setLevel(entity.getLevel());
        dto.setRentArea(entity.getRentAreaEntites().stream()
                .map(RentAreaEntity::getValue)
                .map(String::valueOf)
                .collect(Collectors.joining(", ")));
        dto.setRentPrice(toLong(entity.getRentPrice()));
        dto.setRentPriceDescription(entity.getRentPriceDescription());
        dto.setServiceFee(entity.getServiceFee());
        dto.setCarFee(entity.getCarFee());
        dto.setOvertimeFee(entity.getOvertimeFee());
        dto.setElectricityFee(entity.getElectricityFee());
        dto.setDeposit(entity.getDeposit());
        dto.setPayment(entity.getPayment());
        dto.setRentTime(entity.getRentTime());
        dto.setDecorationTime(entity.getDecorationTime());
        dto.setManagerName(entity.getManagerName());
        dto.setManagerPhone(entity.getManagerPhone());
        dto.setBrokerageFee(entity.getBrokerageFee() != null ? entity.getBrokerageFee() : 0);
        dto.setTypeCode(splitTypeCodes(entity.getType()));
        dto.setNote(entity.getNote());
        dto.setImage(entity.getAvatar());
        return dto;
    }

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        BuildingEntity building = buildingRepository.findById(buildingId)
                .orElseThrow(() -> new EntityNotFoundException("Khong tim thay toa nha voi ID: " + buildingId));
        List<UserEntity> staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        List<UserEntity> staffAssignment = building.getUserEntities();
        List<StaffResponseDTO> staffResponseDTOs = new ArrayList<>();
        ResponseDTO responseDTO = new ResponseDTO();
        for (UserEntity it : staffs) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();
            staffResponseDTO.setStaffId(it.getId());
            staffResponseDTO.setFullName(it.getFullName());
            staffResponseDTO.setChecked(staffAssignment.contains(it) ? "checked" : "");
            staffResponseDTOs.add(staffResponseDTO);
        }
        responseDTO.setData(staffResponseDTOs);
        responseDTO.setMessage("success");
        return responseDTO;
    }

    @Override
    @Transactional
    public ResponseDTO updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO) {
        if (assignmentBuildingDTO == null || assignmentBuildingDTO.getBuildingId() == null) {
            throw new IllegalArgumentException("Thieu thong tin toa nha can phan cong.");
        }
        BuildingEntity building = buildingRepository.findById(assignmentBuildingDTO.getBuildingId())
                .orElseThrow(() -> new EntityNotFoundException("Khong tim thay toa nha voi ID: " + assignmentBuildingDTO.getBuildingId()));

        List<UserEntity> staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        for (UserEntity staff : staffs) {
            staff.getBuildingEntities().removeIf(item -> Objects.equals(item.getId(), building.getId()));
        }

        if (assignmentBuildingDTO.getStaffs() != null && !assignmentBuildingDTO.getStaffs().isEmpty()) {
            List<UserEntity> selectedStaffs = userRepository.findByIdIn(assignmentBuildingDTO.getStaffs());
            for (UserEntity staff : selectedStaffs) {
                boolean assigned = staff.getBuildingEntities().stream()
                        .anyMatch(item -> Objects.equals(item.getId(), building.getId()));
                if (!assigned) {
                    staff.getBuildingEntities().add(building);
                }
            }
        }

        userRepository.saveAll(staffs);
        ResponseDTO responseDTO = new ResponseDTO();
        responseDTO.setMessage("success");
        responseDTO.setDetail("Cap nhat staff phu trach toa nha thanh cong.");
        return responseDTO;
    }

    @Override
    @Transactional
    public void deleteBuildingById(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            return;
        }

        List<AccessoryEntity> accessories = accessoryRepository.findByBuilding_IdIn(ids);
        for (AccessoryEntity accessory : accessories) {
            accessory.setBuilding(null);
        }
        if (!accessories.isEmpty()) {
            accessoryRepository.saveAll(accessories);
        }

        List<AccessoryOrderEntity> accessoryOrders = accessoryOrderRepository.findByBuilding_IdIn(ids);
        for (AccessoryOrderEntity order : accessoryOrders) {
            order.setBuilding(null);
        }
        if (!accessoryOrders.isEmpty()) {
            accessoryOrderRepository.saveAll(accessoryOrders);
        }

        List<RentAreaEntity> rentAreas = rentAreaRepository.findByBuilding_IdIn(ids);
        if (!rentAreas.isEmpty()) {
            rentAreaRepository.deleteAll(rentAreas);
        }

        List<UserEntity> users = userRepository.findAll();
        List<UserEntity> changedUsers = users.stream()
                .filter(user -> user.getBuildingEntities().removeIf(item -> ids.contains(item.getId())))
                .collect(Collectors.toList());
        if (!changedUsers.isEmpty()) {
            userRepository.saveAll(changedUsers);
        }

        buildingRepository.deleteByIdIn(ids);
    }

    @Override
    public List<BuildingSearchResponse> findAll(BuildingSearchRequest buildingSearchRequest, Pageable pageable) {
        List<String> typeCode = buildingSearchRequest.getTypeCode();
        BuildingSearchBuilder buildingSearchBuilder = buildingSearchBuilderConverter.toBuildingSearchBuilder(buildingSearchRequest, typeCode);
        List<BuildingEntity> buildingEntities = buildingRepository.findAll(buildingSearchBuilder, pageable);
        List<BuildingSearchResponse> res = new ArrayList<>();

        for (BuildingEntity item : buildingEntities) {
            BuildingSearchResponse building = buildingConverter.toBuildingSearchResponse(item);
            res.add(building);
        }
        return res;
    }

    @Override
    public int countTotalItems(BuildingSearchRequest buildingSearchRequest) {
        return buildingRepository.countTotalItems(
                buildingSearchBuilderConverter.toBuildingSearchBuilder(buildingSearchRequest, buildingSearchRequest.getTypeCode())
        );
    }

    @Override
    public BuildingDetailResponse findDetailById(Long id) {
        BuildingEntity entity = buildingRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Khong tim thay toa nha voi ID: " + id));
        BuildingDetailResponse response = new BuildingDetailResponse();
        response.setId(entity.getId());
        response.setName(entity.getName());
        response.setDistrictName(District.type().get(entity.getDistrict()));
        response.setAddress(buildAddress(entity));
        response.setTypeDisplay(buildTypeDisplay(entity.getType()));
        response.setNumberOfBasement(entity.getNumberOfBasement());
        response.setFloorArea(entity.getFloorArea());
        response.setRentPrice(entity.getRentPrice());
        response.setRentPriceDescription(entity.getRentPriceDescription());
        response.setRentArea(entity.getRentAreaEntites().stream()
                .map(RentAreaEntity::getValue)
                .map(String::valueOf)
                .collect(Collectors.joining(", ")));
        response.setServiceFee(entity.getServiceFee());
        response.setBrokerageFee(entity.getBrokerageFee());
        response.setManagerName(entity.getManagerName());
        response.setManagerPhone(entity.getManagerPhone());
        response.setStructure(entity.getStructure());
        response.setDirection(entity.getDirection());
        response.setLevel(entity.getLevel());
        response.setCarFee(entity.getCarFee());
        response.setWaterFee(entity.getWaterFee());
        response.setElectricityFee(entity.getElectricityFee());
        response.setOvertimeFee(entity.getOvertimeFee());
        response.setDeposit(entity.getDeposit());
        response.setPayment(entity.getPayment());
        response.setRentTime(entity.getRentTime());
        response.setDecorationTime(entity.getDecorationTime());
        response.setAvatar(entity.getAvatar());
        response.setAssignedStaffNames(entity.getUserEntities().stream()
                .map(UserEntity::getFullName)
                .collect(Collectors.toList()));
        return response;
    }

    @Override
    public Map<Long, String> getBuildingOptions() {
        Map<Long, String> options = new LinkedHashMap<>();
        buildingRepository.findAll().stream()
                .sorted((left, right) -> left.getName().compareToIgnoreCase(right.getName()))
                .forEach(item -> options.put(item.getId(), item.getName()));
        return options;
    }

    private void syncRentAreas(BuildingEntity building, String rentAreaText) {
        List<RentAreaEntity> existingAreas = rentAreaRepository.findByBuilding_Id(building.getId());
        if (!existingAreas.isEmpty()) {
            rentAreaRepository.deleteAll(existingAreas);
        }

        List<RentAreaEntity> newAreas = Arrays.stream(StringUtils.defaultString(rentAreaText).split(","))
                .map(String::trim)
                .filter(StringUtils::isNotBlank)
                .map(this::toInteger)
                .filter(Objects::nonNull)
                .distinct()
                .map(value -> {
                    RentAreaEntity rentAreaEntity = new RentAreaEntity();
                    rentAreaEntity.setBuilding(building);
                    rentAreaEntity.setValue(String.valueOf(value));
                    return rentAreaEntity;
                })
                .collect(Collectors.toList());

        if (!newAreas.isEmpty()) {
            rentAreaRepository.saveAll(newAreas);
        }
    }

    private String joinTypeCodes(List<String> typeCodes) {
        if (typeCodes == null || typeCodes.isEmpty()) {
            return null;
        }
        return typeCodes.stream()
                .filter(StringUtils::isNotBlank)
                .map(String::trim)
                .distinct()
                .collect(Collectors.joining(","));
    }

    private List<String> splitTypeCodes(String typeCodeText) {
        if (StringUtils.isBlank(typeCodeText)) {
            return new ArrayList<>();
        }
        return Arrays.stream(typeCodeText.split(","))
                .map(String::trim)
                .filter(StringUtils::isNotBlank)
                .collect(Collectors.toList());
    }

    private Integer toInteger(Long value) {
        return value == null ? null : value.intValue();
    }

    private Long toLong(Integer value) {
        return value == null ? null : value.longValue();
    }

    private Long toLong(double value) {
        return Math.round(value);
    }

    private Integer toInteger(String value) {
        try {
            return Integer.valueOf(value);
        } catch (NumberFormatException ex) {
            return null;
        }
    }

    private String buildAddress(BuildingEntity entity) {
        List<String> parts = new ArrayList<>();
        if (entity.getStreet() != null && !entity.getStreet().trim().isEmpty()) {
            parts.add(entity.getStreet());
        }
        if (entity.getWard() != null && !entity.getWard().trim().isEmpty()) {
            parts.add(entity.getWard());
        }
        String districtName = District.type().get(entity.getDistrict());
        if (districtName != null && !districtName.trim().isEmpty()) {
            parts.add(districtName);
        }
        return parts.isEmpty() ? "Dang cap nhat dia chi" : String.join(", ", parts);
    }

    private String buildTypeDisplay(String typeCodeText) {
        if (typeCodeText == null || typeCodeText.trim().isEmpty()) {
            return "Dang cap nhat";
        }
        Map<String, String> typeMap = TypeCode.type();
        return Arrays.stream(typeCodeText.split(","))
                .map(String::trim)
                .filter(item -> !item.isEmpty())
                .map(item -> typeMap.getOrDefault(item, item))
                .collect(Collectors.joining(", "));
    }
}
