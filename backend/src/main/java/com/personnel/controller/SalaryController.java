package com.personnel.controller;

import com.personnel.dto.ApiResponse;
import com.personnel.model.Salary;
import com.personnel.service.SalaryService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/salary")
@CrossOrigin(origins = "*")
public class SalaryController {

    private final SalaryService salaryService;

    public SalaryController(SalaryService salaryService) {
        this.salaryService = salaryService;
    }

    @GetMapping("/list")
    public ResponseEntity<ApiResponse<List<Salary>>> getSalaryList() {
        List<Salary> salaries = salaryService.getSalaryList();
        return ResponseEntity.ok(ApiResponse.ok(salaries));
    }

    @GetMapping("/download/{id}")
    public ResponseEntity<ApiResponse<Salary>> downloadSalary(@PathVariable Long id) {
        return salaryService.getSalaryById(id)
                .map(salary -> ResponseEntity.ok(ApiResponse.ok("Salary slip ready for download.", salary)))
                .orElse(ResponseEntity.notFound().build());
    }
}
