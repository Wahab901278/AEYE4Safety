package com.aeye4safety.controller;

import com.aeye4safety.dto.ReportDtos.RiskyIngredientRow;
import com.aeye4safety.dto.ReportDtos.ScanHistoryRow;
import com.aeye4safety.dto.ReportDtos.ScanStatisticsRow;
import com.aeye4safety.dto.ReportDtos.TopIngredientRow;
import com.aeye4safety.dto.ScanDtos.ScanResponse;
import com.aeye4safety.service.ReportService;
import com.aeye4safety.service.ScanService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/reports")
@Tag(name = "7. Reports (admin)", description = "Stored procedures and custom queries - ADMIN role required")
public class ReportController {
    private final ReportService reportService;
    private final ScanService scanService;

    public ReportController(ReportService reportService, ScanService scanService) {
        this.reportService = reportService;
        this.scanService = scanService;
    }

    @GetMapping("/users/{userId}/scan-history")
    @Operation(summary = "STORED PROCEDURE 1 - sp_user_scan_history", description = "CALL sp_user_scan_history(:userId)")
    public List<ScanHistoryRow> scanHistory(@PathVariable Long userId) {
        return reportService.userScanHistory(userId);
    }

    @GetMapping("/users/{userId}/risky-ingredients")
    @Operation(summary = "STORED PROCEDURE 2 - sp_risky_ingredients_for_user",
            description = "CALL sp_risky_ingredients_for_user(:userId)")
    public List<RiskyIngredientRow> riskyIngredients(@PathVariable Long userId) {
        return reportService.riskyIngredientsForUser(userId);
    }

    @GetMapping("/scan-statistics")
    @Operation(summary = "STORED PROCEDURE 3 - sp_scan_statistics",
            description = "CALL sp_scan_statistics(:from, :to). Defaults: last 30 days.")
    public ScanStatisticsRow scanStatistics(
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return reportService.scanStatistics(from, to);
    }

    @GetMapping("/top-ingredients")
    @Operation(summary = "STORED PROCEDURE 4 - sp_top_ingredients", description = "CALL sp_top_ingredients(:limit)")
    public List<TopIngredientRow> topIngredients(@RequestParam(defaultValue = "10") int limit) {
        return reportService.topIngredients(limit);
    }

    @GetMapping("/users/{userId}/unsafe-scans")
    @Operation(summary = "CUSTOM QUERY 3 - a user's scans below a safety score")
    public List<ScanResponse> unsafeScans(@PathVariable Long userId, @RequestParam(defaultValue = "60") int maxScore) {
        return scanService.findUnsafeScans(userId, maxScore);
    }
}
