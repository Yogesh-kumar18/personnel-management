package com.personnel.controller;

import com.personnel.dto.ApiResponse;
import com.personnel.dto.LeaveBalanceDto;
import com.personnel.model.Leave;
import com.personnel.service.LeaveService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/leave")
@CrossOrigin(origins = "*")
public class LeaveController {

    private final LeaveService leaveService;

    public LeaveController(LeaveService leaveService) {
        this.leaveService = leaveService;
    }

    @GetMapping("/balance")
    public ResponseEntity<ApiResponse<LeaveBalanceDto>> getLeaveBalance() {
        LeaveBalanceDto balance = leaveService.getLeaveBalance();
        return ResponseEntity.ok(ApiResponse.ok(balance));
    }

    @GetMapping("/history")
    public ResponseEntity<ApiResponse<List<Leave>>> getLeaveHistory() {
        List<Leave> history = leaveService.getLeaveHistory();
        return ResponseEntity.ok(ApiResponse.ok(history));
    }
}
