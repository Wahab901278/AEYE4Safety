package com.aeye4safety.dto;

import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.model.SafetyStatus;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;

import java.util.List;

public final class InferenceDtos {
    private InferenceDtos() {}

    public record AnalyzeIngredientsRequest(
            @Schema(example = "Sugar, Wheat flour, Palm oil, Aspartame, Peanuts") @NotBlank String ingredients,
            @Schema(example = "Granola bar") String productName) {}

    public record SideEffectsRequest(@Schema(example = "Augmentin 625 Duo Tablet") @NotBlank String medicineName) {}

    public record QuickScanRequest(@Schema(example = "Aspartame") @NotBlank String ingredient) {}

    public record ScanResult(
            Long scanId,
            String productName,
            String analysis,
            SafetyStatus safetyStatus,
            Integer safetyScore,
            List<String> warnings,
            List<String> detectedIngredients,
            List<IngredientResponse> matchedIngredients,
            String extractedText,
            String ocrMethod,
            String modelUsed,
            Boolean personalized,
            Double processingTime) {}

    public record AnalyzeResponse(boolean success, ScanResult scanResult) {}

    public record LabelTextResult(boolean success, String text, List<String> lines, String method,
                                  List<String> ingredients, Double processingTime) {}

    public record AiResult(String response, String modelUsed, double processingTime, boolean fromModel) {}

    public record SideEffectsResult(String medicineName, String sideEffects, String knownSideEffects,
                                    String substitutes, Boolean personalized, Double processingTime) {}

    public record QuickScanResult(String ingredient, String safetyAssessment, IngredientResponse knowledgeBase,
                                  Boolean personalized, Double processingTime) {}

    public record HealthSuggestionsResult(Boolean hasProfile, String suggestions, Double processingTime) {}

    public record ModelStatus(String apiUrl, String model, boolean reachable, boolean visionConfigured,
                              String message) {}
}
