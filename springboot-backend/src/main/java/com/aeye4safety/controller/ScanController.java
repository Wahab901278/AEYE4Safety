package com.aeye4safety.controller;

import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.dto.ReportDtos.RiskyIngredientRow;
import com.aeye4safety.dto.ReportDtos.ScanHistoryRow;
import com.aeye4safety.dto.ScanDtos.ScanRequest;
import com.aeye4safety.dto.ScanDtos.ScanResponse;
import com.aeye4safety.security.CurrentUser;
import com.aeye4safety.service.ReportService;
import com.aeye4safety.service.ScanService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/scans")
@Tag(name = "5. Scans", description = "Stored scans. Users see their own scans, admins see all")
public class ScanController {
    private final ScanService scanService;
    private final ReportService reportService;

    public ScanController(ScanService scanService, ReportService reportService) {
        this.scanService = scanService;
        this.reportService = reportService;
    }

    @GetMapping
    @Operation(summary = "List scans (own scans; all scans for ADMIN)")
    public PageResponse<ScanResponse> list(@ParameterObject
                                           @PageableDefault(size = 20, sort = "createdAt", direction = Sort.Direction.DESC)
                                           Pageable pageable) {
        return scanService.findAll(CurrentUser.require(), pageable);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get a scan by id")
    public ScanResponse get(@PathVariable Long id) {
        return scanService.findById(CurrentUser.require(), id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Create a scan record manually (no image or AI - use /api/inference for that)")
    public ScanResponse create(@Valid @RequestBody ScanRequest req) {
        return scanService.create(CurrentUser.require(), req);
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update a scan (null fields unchanged)")
    public ScanResponse update(@PathVariable Long id, @Valid @RequestBody ScanRequest req) {
        return scanService.update(CurrentUser.require(), id, req);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Delete a scan")
    public void delete(@PathVariable Long id) {
        scanService.delete(CurrentUser.require(), id);
    }

    @GetMapping("/my/unsafe")
    @Operation(summary = "CUSTOM QUERY 3 - my scans with a safety score below maxScore",
            description = "JPQL: scans WHERE user.id = :me AND safetyScore < :maxScore ORDER BY safetyScore")
    public List<ScanResponse> myUnsafe(@RequestParam(defaultValue = "60") int maxScore) {
        return scanService.findUnsafeScans(CurrentUser.require().id(), maxScore);
    }

    @GetMapping("/my/history")
    @Operation(summary = "STORED PROCEDURE 1 - my scan history with ingredient counts",
            description = "CALL sp_user_scan_history(:me)")
    public List<ScanHistoryRow> myHistory() {
        return reportService.userScanHistory(CurrentUser.require().id());
    }

    @GetMapping("/my/risky-ingredients")
    @Operation(summary = "STORED PROCEDURE 2 - risky ingredients I have scanned (HIGH risk or my allergies)",
            description = "CALL sp_risky_ingredients_for_user(:me)")
    public List<RiskyIngredientRow> myRiskyIngredients() {
        return reportService.riskyIngredientsForUser(CurrentUser.require().id());
    }
}
