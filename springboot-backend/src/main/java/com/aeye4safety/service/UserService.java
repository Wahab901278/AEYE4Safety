package com.aeye4safety.service;

import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.dto.UserDtos.UserCreateRequest;
import com.aeye4safety.dto.UserDtos.UserResponse;
import com.aeye4safety.dto.UserDtos.UserUpdateRequest;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.HealthProfile;
import com.aeye4safety.model.Role;
import com.aeye4safety.model.User;
import com.aeye4safety.repository.UserRepository;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class UserService {
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public UserService(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Transactional(readOnly = true)
    public PageResponse<UserResponse> findAll(Pageable pageable) {
        return PageResponse.of(userRepository.findAll(pageable), UserResponse::from);
    }

    @Transactional(readOnly = true)
    public UserResponse findById(Long id) {
        return UserResponse.from(load(id));
    }

    @Transactional
    public UserResponse create(UserCreateRequest req) {
        if (userRepository.existsByUsername(req.username())) throw new BadRequestException("Username already exists");
        if (userRepository.existsByEmail(req.email())) throw new BadRequestException("Email already exists");
        User u = new User();
        u.setUsername(req.username().trim());
        u.setEmail(req.email().trim().toLowerCase());
        u.setPasswordHash(passwordEncoder.encode(req.password()));
        u.setRole(req.role() == null ? Role.USER : req.role());
        u.setActive(req.isActive() == null || req.isActive());
        u.setHealthProfile(new HealthProfile());
        return UserResponse.from(userRepository.save(u));
    }

    @Transactional
    public UserResponse update(Long id, UserUpdateRequest req) {
        User u = load(id);
        if (req.username() != null && !req.username().equals(u.getUsername())) {
            if (userRepository.existsByUsername(req.username())) throw new BadRequestException("Username already exists");
            u.setUsername(req.username().trim());
        }
        if (req.email() != null && !req.email().equalsIgnoreCase(u.getEmail())) {
            if (userRepository.existsByEmail(req.email())) throw new BadRequestException("Email already exists");
            u.setEmail(req.email().trim().toLowerCase());
        }
        if (req.password() != null) u.setPasswordHash(passwordEncoder.encode(req.password()));
        if (req.role() != null) u.setRole(req.role());
        if (req.isActive() != null) u.setActive(req.isActive());
        return UserResponse.from(userRepository.saveAndFlush(u));
    }

    @Transactional
    public void delete(Long id) {
        userRepository.delete(load(id));
    }

    @Transactional(readOnly = true)
    public List<UserResponse> findUsersWithAllergy(String allergen) {
        if (allergen == null || allergen.isBlank()) throw new BadRequestException("allergen is required");
        return userRepository.findUsersWithAllergy(allergen.trim()).stream().map(UserResponse::from).toList();
    }

    private User load(Long id) {
        return userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User", id));
    }
}
