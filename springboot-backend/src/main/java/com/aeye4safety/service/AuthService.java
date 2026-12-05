package com.aeye4safety.service;

import com.aeye4safety.dto.AuthDtos.AuthResponse;
import com.aeye4safety.dto.AuthDtos.ChangePasswordRequest;
import com.aeye4safety.dto.AuthDtos.LoginRequest;
import com.aeye4safety.dto.AuthDtos.RegisterRequest;
import com.aeye4safety.dto.UserDtos.ProfileUpdateRequest;
import com.aeye4safety.dto.UserDtos.UserResponse;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.HealthProfile;
import com.aeye4safety.model.Role;
import com.aeye4safety.model.User;
import com.aeye4safety.repository.UserRepository;
import com.aeye4safety.security.JwtService;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.DisabledException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(UserRepository userRepository, PasswordEncoder passwordEncoder, JwtService jwtService) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @Transactional
    public AuthResponse register(RegisterRequest req) {
        if (userRepository.existsByUsername(req.username())) {
            throw new BadRequestException("Username already exists");
        }
        if (userRepository.existsByEmail(req.email())) {
            throw new BadRequestException("Email already exists");
        }
        User user = new User();
        user.setUsername(req.username().trim());
        user.setEmail(req.email().trim().toLowerCase());
        user.setPasswordHash(passwordEncoder.encode(req.password()));
        user.setRole(Role.USER);
        user.setHealthProfile(new HealthProfile());
        userRepository.save(user);
        return new AuthResponse("User registered successfully", jwtService.generateToken(user), "Bearer",
                UserResponse.from(user));
    }

    @Transactional(readOnly = true)
    public AuthResponse login(LoginRequest req) {
        User user = userRepository.findByUsernameOrEmail(req.username().trim())
                .filter(u -> passwordEncoder.matches(req.password(), u.getPasswordHash()))
                .orElseThrow(() -> new BadCredentialsException("Invalid credentials"));
        if (!user.isActive()) {
            throw new DisabledException("Account is deactivated");
        }
        return new AuthResponse("Login successful", jwtService.generateToken(user), "Bearer", UserResponse.from(user));
    }

    @Transactional(readOnly = true)
    public UserResponse getProfile(Long userId) {
        return UserResponse.from(load(userId));
    }

    @Transactional
    public UserResponse updateProfile(Long userId, ProfileUpdateRequest req) {
        User user = load(userId);
        if (req.email() != null && !req.email().equalsIgnoreCase(user.getEmail())) {
            userRepository.findByEmail(req.email().toLowerCase())
                    .filter(other -> !other.getId().equals(userId))
                    .ifPresent(other -> { throw new BadRequestException("Email already exists"); });
            user.setEmail(req.email().toLowerCase());
        }
        HealthProfile p = user.getHealthProfile();
        if (p == null) {
            p = new HealthProfile();
            user.setHealthProfile(p);
        }
        if (req.age() != null) p.setAge(req.age());
        if (req.gender() != null) p.setGender(req.gender());
        if (req.weight() != null) p.setWeight(req.weight());
        if (req.height() != null) p.setHeight(req.height());
        if (req.medicalConditions() != null) p.setMedicalConditions(req.medicalConditions());
        if (req.allergies() != null) p.setAllergies(req.allergies());
        if (req.medications() != null) p.setMedications(req.medications());
        if (req.dietaryRestrictions() != null) p.setDietaryRestrictions(req.dietaryRestrictions());
        if (req.healthGoals() != null) p.setHealthGoals(req.healthGoals());
        userRepository.saveAndFlush(user);
        return UserResponse.from(user);
    }

    @Transactional
    public void changePassword(Long userId, ChangePasswordRequest req) {
        User user = load(userId);
        if (!passwordEncoder.matches(req.currentPassword(), user.getPasswordHash())) {
            throw new BadRequestException("Current password is incorrect");
        }
        user.setPasswordHash(passwordEncoder.encode(req.newPassword()));
    }

    private User load(Long id) {
        return userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User", id));
    }
}
