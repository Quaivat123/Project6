package com.javaweb.service;

import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingDetailResponse;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Map;

public interface BuildingService {
    BuildingDTO save(BuildingDTO buildingDTO);
    BuildingDTO findById(Long id);
    ResponseDTO listStaffs(Long buildingId);
    ResponseDTO updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO);
    void deleteBuildingById(List<Long> ids);
    List<BuildingSearchResponse> findAll(BuildingSearchRequest buildingSearchRequest, Pageable pageable);
    int countTotalItems(BuildingSearchRequest buildingSearchRequest);
    BuildingDetailResponse findDetailById(Long id);
    Map<Long, String> getBuildingOptions();
}
