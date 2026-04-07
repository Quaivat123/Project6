package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.enums.District;
import com.javaweb.enums.TypeCode;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingDetailResponse;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityNotFoundException;
import java.util.ArrayList;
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
    private BuildingSearchBuilderConverter buildingSearchBuilderConverter;

    @Autowired
    private BuildingConverter buildingConverter;

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        BuildingEntity building = buildingRepository.findById(buildingId)
                .orElseThrow(() -> new EntityNotFoundException("Không tìm thấy tòa nhà với ID: " + buildingId));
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
            throw new IllegalArgumentException("Thiếu thông tin tòa nhà cần phân công.");
        }
        BuildingEntity building = buildingRepository.findById(assignmentBuildingDTO.getBuildingId())
                .orElseThrow(() -> new EntityNotFoundException("Không tìm thấy tòa nhà với ID: " + assignmentBuildingDTO.getBuildingId()));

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
        responseDTO.setDetail("Cập nhật staff phụ trách tòa nhà thành công.");
        return responseDTO;
    }

    @Override
    @Transactional
    public void deleteBuildingById(List<Long> ids) {
        if (ids != null && !ids.isEmpty()) {
            buildingRepository.deleteByIdIn(ids);
        }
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
                .orElseThrow(() -> new EntityNotFoundException("Không tìm thấy tòa nhà với ID: " + id));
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
        return parts.isEmpty() ? "Đang cập nhật địa chỉ" : String.join(", ", parts);
    }

    private String buildTypeDisplay(String typeCodeText) {
        if (typeCodeText == null || typeCodeText.trim().isEmpty()) {
            return "Đang cập nhật";
        }
        Map<String, String> typeMap = TypeCode.type();
        return java.util.Arrays.stream(typeCodeText.split(","))
                .map(String::trim)
                .filter(item -> !item.isEmpty())
                .map(item -> typeMap.getOrDefault(item, item))
                .collect(Collectors.joining(", "));
    }
}
