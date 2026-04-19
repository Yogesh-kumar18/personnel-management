package com.personnel.service;

import com.personnel.model.Salary;
import com.personnel.repository.SalaryRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class SalaryService {

    private static final Long DEFAULT_USER_ID = 1L;
    private final SalaryRepository salaryRepository;

    public SalaryService(SalaryRepository salaryRepository) {
        this.salaryRepository = salaryRepository;
    }

    public List<Salary> getSalaryList() {
        return salaryRepository.findByUserIdOrderByCreatedAtDesc(DEFAULT_USER_ID);
    }

    public Optional<Salary> getSalaryById(Long id) {
        return salaryRepository.findById(id);
    }
}
