package com.aeye4safety.controller;

import com.aeye4safety.dto.InferenceDtos.AnalyzeIngredientsRequest;
import com.aeye4safety.dto.InferenceDtos.AnalyzeResponse;
import com.aeye4safety.dto.InferenceDtos.HealthSuggestionsResult;
import com.aeye4safety.dto.InferenceDtos.ModelStatus;
import com.aeye4safety.dto.InferenceDtos.LabelTextResult;
import com.aeye4safety.dto.InferenceDtos.QuickScanRequest;
import com.aeye4safety.dto.InferenceDtos.QuickScanResult;
import com.aeye4safety.dto.InferenceDtos.SideEffectsRequest;
import com.aeye4safety.dto.InferenceDtos.SideEffectsResult;
import com.aeye4safety.security.AuthUser;
import com.aeye4safety.security.CurrentUser;
import com.aeye4safety.service.InferenceService;
import com.aeye4safety.service.ScanService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/inference")
@Tag(name = "6. AI inference", description = "Multimodal NVIDIA model: reads the label photo and writes the safety assessment")
public class InferenceController {
    private final ScanService scanService;
    private final InferenceService inferenceService;

    public InferenceController(ScanService scanService, InferenceService inferenceService) {
        this.scanService = scanService;
        this.inferenceService = inferenceService;
    }

    @PostMapping(value = "/analyze-image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(summary = "Full scan: image -> label text -> ingredients -> AI analysis -> stored scan",
            description = "Login is optional. When logged in, the analysis is personalised with the health profile "
                    + "and the scan is stored under the user.")
    public AnalyzeResponse analyzeImage(@RequestPart("image") MultipartFile image,
                                        @RequestParam(value = "product_name", required = false) String productName) {
        Long userId = CurrentUser.optional().map(AuthUser::id).orElse(null);
        return new AnalyzeResponse(true, scanService.analyzeImage(userId, image, productName));
    }

    @PostMapping("/analyze-ingredients")
    @Operation(summary = "Analyse a typed ingredient list (personalised) and store it as a scan")
    public AnalyzeResponse analyzeIngredients(@Valid @RequestBody AnalyzeIngredientsRequest req) {
        return new AnalyzeResponse(true,
                scanService.analyzeText(CurrentUser.require().id(), req.ingredients(), req.productName()));
    }

    @PostMapping(value = "/extract-text", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(summary = "Text only: read the label text and ingredient candidates from an image (not stored)")
    public LabelTextResult extractText(@RequestPart("image") MultipartFile image) {
        return inferenceService.extractLabelText(image);
    }

    @PostMapping("/side-effects")
    @Operation(summary = "Medicine side effects (AI, personalised) + data from the medicines table")
    public SideEffectsResult sideEffects(@Valid @RequestBody SideEffectsRequest req) {
        return inferenceService.sideEffects(CurrentUser.require().id(), req.medicineName());
    }

    @PostMapping("/quick-scan")
    @Operation(summary = "Quick safety check of a single ingredient")
    public QuickScanResult quickScan(@Valid @RequestBody QuickScanRequest req) {
        return inferenceService.quickScan(CurrentUser.require().id(), req.ingredient());
    }

    @GetMapping("/health-suggestions")
    @Operation(summary = "Personalised nutrition suggestions from the health profile")
    public HealthSuggestionsResult healthSuggestions() {
        return inferenceService.healthSuggestions(CurrentUser.require().id());
    }

    @GetMapping("/model-status")
    @Operation(summary = "Is the NVIDIA model endpoint reachable and is the API key configured?")
    public ModelStatus modelStatus() {
        return inferenceService.modelStatus();
    }
}
