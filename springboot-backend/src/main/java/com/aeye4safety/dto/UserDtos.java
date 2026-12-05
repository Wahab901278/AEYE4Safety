package com.aeye4safety.dto;

import com.aeye4safety.model.HealthProfile;
import com.aeye4safety.model.Role;
import com.aeye4safety.model.User;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import java.time.LocalDateTime;
import java.util.List;

public final class UserDtos {
    private UserDtos() {}

    public record UserResponse(
            Long id, String username, String email, Role role, Boolean isActive, LocalDateTime createdAt,
            Integer age, String gender, Double weight, Double height, Double bmi,
            List<String> medicalConditions, List<String> allergies, List<String> medications,
            List<String> dietaryRestrictions, List<String> healthGoals) {
        public static UserResponse from(User u) {
            HealthProfile p = u.getHealthProfile();
            return new UserResponse(u.getId(), u.getUsername(), u.getEmail(), u.getRole(), u.isActive(), u.getCreatedAt(),
                    p == null ? null : p.getAge(),
                    p == null ? null : p.getGender(),
                    p == null ? null : p.getWeight(),
                    p == null ? null : p.getHeight(),
                    p == null ? null : p.getBmi(),
                    p == null ? List.of() : p.getMedicalConditions(),
                    p == null ? List.of() : p.getAllergies(),
                    p == null ? List.of() : p.getMedications(),
                    p == null ? List.of() : p.getDietaryRestrictions(),
                    p == null ? List.of() : p.getHealthGoals());
        }
    }

    public record ProfileUpdateRequest(
            @Email String email,
            @Schema(example = "28") @Min(0) @Max(130) Integer age,
            @Schema(example = "female") @Size(max = 10) String gender,
            @Schema(example = "60") @Positive Double weight,
            @Schema(example = "165") @Positive Double height,
            @Schema(example = "[\"Asthma\"]") List<String> medicalConditions,
            @Schema(example = "[\"Peanuts\", \"Dairy\"]") List<String> allergies,
            List<String> medications,
            @Schema(example = "[\"Vegetarian\"]") List<String> dietaryRestrictions,
            List<String> healthGoals) {}

    public record UserCreateRequest(
            @NotBlank @Size(min = 3, max = 80) String username,
            @NotBlank @Email String email,
            @NotBlank @Size(min = 6, max = 100) String password,
            Role role,
            Boolean isActive) {
        @Override
        public String toString() {
            return "UserCreateRequest[username=" + username + ", email=" + email + ", role=" + role + ", password=****]";
        }
    }

    public record UserUpdateRequest(
            @Size(min = 3, max = 80) String username,
            @Email String email,
            @Size(min = 6, max = 100) String password,
            Role role,
            Boolean isActive) {
        @Override
        public String toString() {
            return "UserUpdateRequest[username=" + username + ", email=" + email + ", role=" + role
                    + ", isActive=" + isActive + ", password=" + (password == null ? "null" : "****") + "]";
        }
    }
}
