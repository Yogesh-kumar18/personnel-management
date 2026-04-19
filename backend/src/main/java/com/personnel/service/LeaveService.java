package com.personnel.service;

import com.personnel.dto.LeaveBalanceDto;
import com.personnel.model.Leave;
import com.personnel.repository.LeaveRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LeaveService {

    private static final Long DEFAULT_USER_ID = 1L;
    private final LeaveRepository leaveRepository;

    public LeaveService(LeaveRepository leaveRepository) {
        this.leaveRepository = leaveRepository;
    }

    public LeaveBalanceDto getLeaveBalance() {
        List<Leave> leaves = leaveRepository.findByUserId(DEFAULT_USER_ID);
        int annual = leaves.stream().filter(l -> "ANNUAL".equals(l.getType())).mapToInt(Leave::getBalance).sum();
        int sick   = leaves.stream().filter(l -> "SICK".equals(l.getType())).mapToInt(Leave::getBalance).sum();
        int casual = leaves.stream().filter(l -> "CASUAL".equals(l.getType())).mapToInt(Leave::getBalance).sum();
        int earned = leaves.stream().filter(l -> "EARNED".equals(l.getType())).mapToInt(Leave::getBalance).sum();
        return new LeaveBalanceDto(annual, sick, casual, earned, annual + sick + casual + earned);
    }

    public List<Leave> getLeaveHistory() {
        return leaveRepository.findByUserId(DEFAULT_USER_ID);
    }
}
