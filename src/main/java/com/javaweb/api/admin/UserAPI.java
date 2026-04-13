package com.javaweb.api.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.exception.MyException;
import com.javaweb.model.dto.PasswordDTO;
import com.javaweb.model.dto.UserDTO;
import com.javaweb.security.utils.SecurityUtils;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
public class UserAPI {

    @Autowired
    private IUserService userService;

    @PostMapping
    public ResponseEntity<UserDTO> createUsers(@RequestBody UserDTO newUser) {
        return ResponseEntity.ok(userService.insert(newUser));
    }

    @PutMapping("/{id}")
    public ResponseEntity<UserDTO> updateUsers(@PathVariable("id") long id, @RequestBody UserDTO userDTO) {
        return ResponseEntity.ok(userService.update(id, userDTO));
    }

    @PutMapping("/change-password/{id}")
    public ResponseEntity<String> changePasswordUser(@PathVariable("id") long id, @RequestBody PasswordDTO passwordDTO) {
        if (!canManageUser(id, null)) {
            return ResponseEntity.status(HttpStatus.FORBIDDEN).body("forbidden");
        }
        try {
            userService.updatePassword(id, passwordDTO);
            return ResponseEntity.ok(SystemConstant.UPDATE_SUCCESS);
        } catch (MyException e) {
            //LOGGER.error(e.getMessage());
            return ResponseEntity.ok(e.getMessage());
        }
    }

    @PutMapping("/password/{id}/reset")
    public ResponseEntity<UserDTO> resetPassword(@PathVariable("id") long id) {
        return ResponseEntity.ok(userService.resetPassword(id));
    }

    @PutMapping("/profile/{username}")
    public ResponseEntity<UserDTO> updateProfileOfUser(@PathVariable("username") String username, @RequestBody UserDTO userDTO) {
        if (!canManageUser(null, username)) {
            return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
        }
        return ResponseEntity.ok(userService.updateProfileOfUser(username, userDTO));
    }

    @DeleteMapping
    public ResponseEntity<Void> deleteUsers(@RequestBody long[] idList) {
        if (idList.length > 0) {
            Long currentUserId = SecurityUtils.getPrincipal().getId();
            long[] filteredIds = java.util.Arrays.stream(idList)
                    .filter(id -> currentUserId == null || id != currentUserId)
                    .toArray();
            if (filteredIds.length > 0) {
                userService.delete(filteredIds);
            }
        }
        return ResponseEntity.noContent().build();
    }

    private boolean canManageUser(Long userId, String username) {
        boolean isPrivileged = SecurityUtils.getAuthorities().contains("ROLE_MANAGER")
                || SecurityUtils.getAuthorities().contains("ROLE_ADMIN");
        if (isPrivileged) {
            return true;
        }
        if (userId != null) {
            return SecurityUtils.getPrincipal().getId() != null
                    && SecurityUtils.getPrincipal().getId().equals(userId);
        }
        return username != null && username.equalsIgnoreCase(SecurityUtils.getPrincipal().getUsername());
    }
}
