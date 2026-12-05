package com.aeye4safety.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class AuthDtos {
    private AuthDtos() {}

    public record RegisterRequest(
            @Schema(example = "newuser") @NotBlank @Size(min = 3, max = 80) String username,
            @Schema(example = "newuser@example.com") @NotBlank @Email String email,
            @Schema(example = "password123") @NotBlank @Size(min = 6, max = 100) String password) {
        @Override
        public String toString() {
            return "RegisterRequest[username=" + username + ", email=" + email + ", password=****]";
        }
    }

    public record LoginRequest(
            @Schema(description = "Username or e-mail", example = "admin") @NotBlank String username,
            @Schema(example = "admin123") @NotBlank String password) {
        @Override
        public String toString() {
            return "LoginRequest[username=" + username + ", password=****]";
        }
    }

    public record ChangePasswordRequest(
            @NotBlank String currentPassword,
            @NotBlank @Size(min = 6, max = 100) String newPassword) {
        @Override
        public String toString() {
            return "ChangePasswordRequest[****]";
        }
    }

    public record AuthResponse(String message, String accessToken, String tokenType, UserDtos.UserResponse user) {}

    public record MessageResponse(String message) {}
}
