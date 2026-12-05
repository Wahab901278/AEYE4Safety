package com.aeye4safety.dto;

import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.model.SafetyStatus;
import com.aeye4safety.model.Scan;
import com.aeye4safety.model.ScanStatus;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Size;

import java.time.LocalDateTime;
import java.util.List;

public final class ScanDtos {
    private ScanDtos() {}

    public record ScanRequest(
            @Schema(description = "Owner; defaults to the caller. Only admins may set another user.") Long userId,
            @Schema(example = "Chocolate cookies") @Size(max = 200) String productName,
            @Schema(example = "INGREDIENTS: Sugar, Wheat flour, Palm oil") String extractedText,
            @Schema(example = "[1, 2, 3]") List<Long> ingredientIds,
            String aiAnalysis,
            SafetyStatus safetyStatus,
            @Min(0) @Max(100) Integer safetyScore,
            ScanStatus status) {}

    public record ScanResponse(Long id, Long userId, String username, String productName, String imagePath,
                               String extractedText, String ocrMethod, String aiAnalysis, SafetyStatus safetyStatus,
                               Integer safetyScore, Long processingMs, ScanStatus status, LocalDateTime createdAt,
                               List<IngredientResponse> ingredients) {
        public static ScanResponse from(Scan s) {
            return new ScanResponse(s.getId(),
                    s.getUser() == null ? null : s.getUser().getId(),
                    s.getUser() == null ? null : s.getUser().getUsername(),
                    s.getProductName(), s.getImagePath(), s.getExtractedText(), s.getOcrMethod(), s.getAiAnalysis(),
                    s.getSafetyStatus(), s.getSafetyScore(), s.getProcessingMs(), s.getStatus(), s.getCreatedAt(),
                    s.getIngredients().stream().map(IngredientResponse::from).toList());
        }
    }
}
