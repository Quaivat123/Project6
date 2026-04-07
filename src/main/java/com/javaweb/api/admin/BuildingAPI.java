package com.javaweb.api.admin;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.persistence.EntityNotFoundException;
import java.util.List;

@RestController(value = "buildingAPIOfAdmin")
@RequestMapping("/api/building")
public class BuildingAPI {

    @Autowired
    private BuildingService buildingService;

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private RentAreaRepository rentAreaRepository;

    @PostMapping
    public BuildingDTO addOrUpdateBuilding(@RequestBody BuildingDTO buildingDTO) {
        return buildingDTO;
    }

    @DeleteMapping("/{ids}")
    public ResponseDTO deleteBuilding(@PathVariable List<Long> ids) {
        rentAreaRepository.deleteByIdIn(ids);
        buildingService.deleteBuildingById(ids);
        ResponseDTO responseDTO = new ResponseDTO();
        responseDTO.setMessage("success");
        responseDTO.setDetail("Xóa tòa nhà thành công.");
        return responseDTO;
    }

    @GetMapping("/{id}/staffs")
    public ResponseDTO listStaffs(@PathVariable Long id) {
        return buildingService.listStaffs(id);
    }

    @PostMapping("/assignment")
    public ResponseDTO updateAssignmentBuilding(@RequestBody AssignmentBuildingDTO assignmentBuildingDTO) {
        return buildingService.updateAssignmentBuilding(assignmentBuildingDTO);
    }

    @GetMapping("/test/{id}")
    public String testFindById(@PathVariable Long id) {
        try {
            BuildingEntity building = buildingRepository.findById(id)
                    .orElseThrow(() -> new EntityNotFoundException("findById KHÔNG TÌM THẤY building với id: " + id));
            return "OK! TÌM THẤY building: " + building.getName();
        } catch (Exception e) {
            return "LỖI! KHÔNG TÌM THẤY hoặc có lỗi khác: " + e.getMessage();
        }
    }
}
