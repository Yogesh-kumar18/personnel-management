package com.personnel.controller;

import com.personnel.dto.ApiResponse;
import com.personnel.dto.UserUpdateRequestDto;
import com.personnel.model.User;
import com.personnel.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
@CrossOrigin(origins = "*")
public class UserController {

    private static final Logger log = LoggerFactory.getLogger(UserController.class);
    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/profile")
    public ResponseEntity<ApiResponse<User>> getProfile() {
        return userService.getUserProfile()
                .map(user -> ResponseEntity.ok(ApiResponse.ok(user)))
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/update-request")
    public ResponseEntity<ApiResponse<?>> submitUpdateRequest(@RequestBody UserUpdateRequestDto request) {
        try {
            User updatedUser = userService.submitUpdateRequest(request);
            return ResponseEntity.ok(ApiResponse.ok("Update request submitted. Pending admin approval.", updatedUser));
        } catch (Exception e) {
            log.error("Error submitting update request", e);
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @PostMapping("/approve-update/{userId}")
    public ResponseEntity<ApiResponse<User>> approveUpdate(@PathVariable Long userId) {
        try {
            User user = userService.approveUpdateRequest(userId);
            return ResponseEntity.ok(ApiResponse.ok("Update approved successfully.", user));
        } catch (Exception e) {
            log.error("Error approving update", e);
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }
}
