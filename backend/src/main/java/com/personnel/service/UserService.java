package com.personnel.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.personnel.dto.UserUpdateRequestDto;
import com.personnel.model.User;
import com.personnel.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UserService {

    private static final Logger log = LoggerFactory.getLogger(UserService.class);
    private static final Long DEFAULT_USER_ID = 1L;

    private final UserRepository userRepository;
    private final ObjectMapper objectMapper;

    public UserService(UserRepository userRepository, ObjectMapper objectMapper) {
        this.userRepository = userRepository;
        this.objectMapper = objectMapper;
    }

    public Optional<User> getUserProfile() {
        return userRepository.findById(DEFAULT_USER_ID);
    }

    public User submitUpdateRequest(UserUpdateRequestDto request) throws Exception {
        User user = userRepository.findById(DEFAULT_USER_ID)
                .orElseThrow(() -> new RuntimeException("User not found"));
        String pendingData = objectMapper.writeValueAsString(request);
        user.setPendingUpdateData(pendingData);
        user.setUpdatePending(true);
        log.info("Update request submitted for user: {}", user.getName());
        return userRepository.save(user);
    }

    public User approveUpdateRequest(Long userId) throws Exception {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        if (!Boolean.TRUE.equals(user.getUpdatePending()) || user.getPendingUpdateData() == null) {
            throw new RuntimeException("No pending update for this user");
        }
        UserUpdateRequestDto pending = objectMapper.readValue(
                user.getPendingUpdateData(), UserUpdateRequestDto.class);
        if (pending.getName() != null) user.setName(pending.getName());
        if (pending.getBloodGroup() != null) user.setBloodGroup(pending.getBloodGroup());
        if (pending.getDob() != null) user.setDob(pending.getDob());
        if (pending.getGroup() != null) user.setGroup(pending.getGroup());
        user.setUpdatePending(false);
        user.setPendingUpdateData(null);
        log.info("Update approved for user: {}", user.getName());
        return userRepository.save(user);
    }
}
