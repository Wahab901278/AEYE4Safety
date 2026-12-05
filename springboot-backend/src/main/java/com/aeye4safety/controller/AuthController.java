package com.aeye4safety.controller;

import com.aeye4safety.dto.AuthDtos.AuthResponse;
import com.aeye4safety.dto.AuthDtos.ChangePasswordRequest;
import com.aeye4safety.dto.AuthDtos.LoginRequest;
import com.aeye4safety.dto.AuthDtos.MessageResponse;
import com.aeye4safety.dto.AuthDtos.RegisterRequest;
import com.aeye4safety.dto.UserDtos.ProfileUpdateRequest;
import com.aeye4safety.dto.UserDtos.UserResponse;
import com.aeye4safety.security.CurrentUser;
import com.aeye4safety.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirements;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@Tag(name = "1. Authentication", description = "Register, login (JWT) and the caller's own profile")
public class AuthController {
    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/register")
    @ResponseStatus(HttpStatus.CREATED)
    @SecurityRequirements
    @Operation(summary = "Register a new user and receive a JWT")
    public AuthResponse register(@Valid @RequestBody RegisterRequest req) {
        return authService.register(req);
    }

    @PostMapping("/login")
    @SecurityRequirements
    @Operation(summary = "Login with username or e-mail; returns access_token")
    public AuthResponse login(@Valid @RequestBody LoginRequest req) {
        return authService.login(req);
    }

    @GetMapping("/profile")
    @Operation(summary = "Get the logged-in user's profile (incl. health profile)")
    public Map<String, UserResponse> getProfile() {
        return Map.of("user", authService.getProfile(CurrentUser.require().id()));
    }

    @PutMapping("/profile")
    @Operation(summary = "Update e-mail and health profile; omitted fields are unchanged")
    public Map<String, Object> updateProfile(@Valid @RequestBody ProfileUpdateRequest req) {
        UserResponse user = authService.updateProfile(CurrentUser.require().id(), req);
        return Map.of("message", "Profile updated successfully", "user", user);
    }

    @PostMapping("/change-password")
    @Operation(summary = "Change the logged-in user's password")
    public MessageResponse changePassword(@Valid @RequestBody ChangePasswordRequest req) {
        authService.changePassword(CurrentUser.require().id(), req);
        return new MessageResponse("Password changed successfully");
    }
}
