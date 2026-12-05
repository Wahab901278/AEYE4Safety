package com.aeye4safety.service;

import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.dto.InferenceDtos.AiResult;
import com.aeye4safety.dto.InferenceDtos.HealthSuggestionsResult;
import com.aeye4safety.dto.InferenceDtos.ModelStatus;
import com.aeye4safety.dto.InferenceDtos.LabelTextResult;
import com.aeye4safety.dto.InferenceDtos.QuickScanResult;
import com.aeye4safety.dto.InferenceDtos.SideEffectsResult;
import com.aeye4safety.exception.AiServiceException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.HealthProfile;
import com.aeye4safety.model.Medicine;
import com.aeye4safety.repository.IngredientRepository;
import com.aeye4safety.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.Optional;

@Service
public class InferenceService {
    private final AiInferenceService ai;
    private final VisionService vision;
    private final FileStorageService fileStorage;
    private final MedicineService medicineService;
    private final IngredientRepository ingredientRepository;
    private final UserRepository userRepository;

    public InferenceService(AiInferenceService ai, VisionService vision, FileStorageService fileStorage,
                            MedicineService medicineService, IngredientRepository ingredientRepository,
                            UserRepository userRepository) {
        this.ai = ai;
        this.vision = vision;
        this.fileStorage = fileStorage;
        this.medicineService = medicineService;
        this.ingredientRepository = ingredientRepository;
        this.userRepository = userRepository;
    }

    public LabelTextResult extractLabelText(MultipartFile file) {
        fileStorage.validate(file);
        long start = System.currentTimeMillis();
        try {
            VisionService.LabelText t = vision.readLabel(file.getBytes(), file.getContentType());
            return new LabelTextResult(true, t.text(), vision.lines(t.text()), t.method(),
                    vision.parseIngredients(t.text()), (System.currentTimeMillis() - start) / 1000.0);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read uploaded image", e);
        }
    }

    @Transactional(readOnly = true)
    public SideEffectsResult sideEffects(Long userId, String medicineName) {
        String profile = profileText(userId);
        Optional<Medicine> known = medicineService.findByName(medicineName);
        String prompt = profile == null
                ? "What are the side effects of " + medicineName + "? List the most common and serious ones."
                : "What are the side effects of " + medicineName + "? Consider the following user profile: "
                  + profile + ". Provide personalized warnings and considerations.";
        AiResult r = ai.ask(prompt);
        if (!r.fromModel() && known.isEmpty()) {
            throw new AiServiceException("AI model unavailable and '" + medicineName + "' is not in the medicine database", null);
        }
        return new SideEffectsResult(known.map(Medicine::getName).orElse(medicineName),
                r.fromModel() ? r.response() : null,
                known.map(Medicine::getSideEffects).orElse(null),
                known.map(Medicine::getSubstitutes).orElse(null),
                profile != null, r.processingTime());
    }

    @Transactional(readOnly = true)
    public QuickScanResult quickScan(Long userId, String ingredient) {
        String profile = profileText(userId);
        var known = ingredientRepository.findByNameIgnoreCase(ingredient.trim()).map(IngredientResponse::from).orElse(null);
        String prompt = profile == null
                ? "Quick safety check: Is '" + ingredient + "' generally safe for consumption? Provide a brief assessment."
                : "Quick safety check: Is '" + ingredient + "' safe for someone with this profile: " + profile
                  + "? Provide a brief yes/no answer with key concerns if any.";
        AiResult r = ai.ask(prompt);
        if (!r.fromModel() && known == null) {
            throw new AiServiceException("AI model unavailable and '" + ingredient + "' is not in the ingredient database", null);
        }
        String assessment = r.fromModel() ? r.response()
                : "Risk level " + known.riskLevel() + (Boolean.TRUE.equals(known.isAllergen()) ? ", common allergen" : "")
                  + (known.sideEffects() == null ? "" : ". " + known.sideEffects());
        return new QuickScanResult(ingredient, assessment, known, profile != null, r.processingTime());
    }

    @Transactional(readOnly = true)
    public HealthSuggestionsResult healthSuggestions(Long userId) {
        String profile = profileText(userId);
        if (profile == null) {
            return new HealthSuggestionsResult(false,
                    "Please complete your health profile to get personalized recommendations.", 0.0);
        }
        AiResult r = ai.ask("Based on this user health profile: " + profile + ", provide personalized nutritional "
                + "and health recommendations. Focus on foods to eat, avoid, and general health tips.");
        if (!r.fromModel()) throw new AiServiceException("AI model is currently unavailable, please try again later", null);
        return new HealthSuggestionsResult(true, r.response(), r.processingTime());
    }

    public ModelStatus modelStatus() {
        boolean up = ai.isReachable();
        String message = up ? "NVIDIA model endpoint is reachable"
                : vision.isConfigured() ? "NVIDIA model endpoint is not reachable"
                : "NVIDIA_API_KEY is not configured";
        return new ModelStatus(ai.getUrl(), ai.getModel(), up, vision.isConfigured(), message);
    }

    private String profileText(Long userId) {
        if (userId == null) return null;
        var user = userRepository.findById(userId).orElseThrow(() -> new ResourceNotFoundException("User", userId));
        HealthProfile p = user.getHealthProfile();
        return p == null ? null : p.toPromptText();
    }
}
