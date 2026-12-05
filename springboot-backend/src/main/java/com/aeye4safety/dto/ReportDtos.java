package com.aeye4safety.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;

public final class ReportDtos {
    private ReportDtos() {}

    public record ScanHistoryRow(Long scanId, String productName, String safetyStatus, Integer safetyScore,
                                 String status, LocalDateTime createdAt, Long ingredientCount, Long highRiskCount) {}

    public record RiskyIngredientRow(Long ingredientId, String ingredientName, String category, String riskLevel,
                                     String reason, Long timesScanned) {}

    public record ScanStatisticsRow(LocalDate from, LocalDate to, Long totalScans, Long distinctUsers,
                                    Long completedScans, Long failedScans, Long safeProducts, Long unsafeProducts,
                                    Double avgSafetyScore, Long avgProcessingMs) {}

    public record TopIngredientRow(Long ingredientId, String ingredientName, String riskLevel, Boolean isAllergen,
                                   Long scanCount) {}
}
