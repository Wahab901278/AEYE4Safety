package com.aeye4safety.service;

import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.dto.InferenceDtos.AiResult;
import com.aeye4safety.dto.InferenceDtos.ScanResult;
import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.dto.ScanDtos.ScanRequest;
import com.aeye4safety.dto.ScanDtos.ScanResponse;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ForbiddenException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.HealthProfile;
import com.aeye4safety.model.Ingredient;
import com.aeye4safety.model.RiskLevel;
import com.aeye4safety.model.SafetyStatus;
import com.aeye4safety.model.Scan;
import com.aeye4safety.model.ScanStatus;
import com.aeye4safety.model.User;
import com.aeye4safety.repository.IngredientRepository;
import com.aeye4safety.repository.ScanRepository;
import com.aeye4safety.repository.UserRepository;
import com.aeye4safety.security.AuthUser;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

@Service
public class ScanService {
    private static final Map<String, List<String>> ALLERGY_SYNONYMS = Map.ofEntries(
            Map.entry("dairy", List.of("milk", "cheese", "butter", "cream", "yogurt", "yoghurt", "whey", "casein", "lactose", "parmesan", "mozzarella", "ghee")),
            Map.entry("milk", List.of("milk", "cheese", "butter", "cream", "yogurt", "whey", "casein", "lactose")),
            Map.entry("lactose", List.of("milk", "cheese", "cream", "lactose", "whey")),
            Map.entry("nuts", List.of("nut", "almond", "walnut", "cashew", "pecan", "hazelnut", "pistachio", "peanut", "macadamia")),
            Map.entry("tree nuts", List.of("almond", "walnut", "cashew", "pecan", "hazelnut", "pistachio", "macadamia")),
            Map.entry("peanuts", List.of("peanut", "groundnut", "arachis")),
            Map.entry("gluten", List.of("wheat", "flour", "barley", "rye", "malt", "bread", "pasta", "semolina", "spelt", "dough", "noodle")),
            Map.entry("wheat", List.of("wheat", "flour", "bread", "semolina", "spelt", "dough", "pasta", "noodle")),
            Map.entry("eggs", List.of("egg", "albumin", "mayonnaise")),
            Map.entry("fish", List.of("fish", "salmon", "tuna", "cod", "anchovy", "sardine", "tilapia")),
            Map.entry("shellfish", List.of("shrimp", "prawn", "crab", "lobster", "shellfish", "oyster", "mussel", "clam", "squid")),
            Map.entry("soy", List.of("soy", "soya", "tofu", "edamame", "lecithin")),
            Map.entry("sesame", List.of("sesame", "tahini")));

    private final ScanRepository scanRepository;
    private final UserRepository userRepository;
    private final IngredientRepository ingredientRepository;
    private final IngredientService ingredientService;
    private final VisionService visionService;
    private final AiInferenceService aiService;
    private final FileStorageService fileStorage;

    public ScanService(ScanRepository scanRepository, UserRepository userRepository,
                       IngredientRepository ingredientRepository, IngredientService ingredientService,
                       VisionService visionService, AiInferenceService aiService, FileStorageService fileStorage) {
        this.scanRepository = scanRepository;
        this.userRepository = userRepository;
        this.ingredientRepository = ingredientRepository;
        this.ingredientService = ingredientService;
        this.visionService = visionService;
        this.aiService = aiService;
        this.fileStorage = fileStorage;
    }

    @Transactional(readOnly = true)
    public PageResponse<ScanResponse> findAll(AuthUser caller, Pageable pageable) {
        var page = caller.isAdmin()
                ? scanRepository.findAll(pageable)
                : scanRepository.findByUserIdOrderByCreatedAtDesc(caller.id(), pageable);
        return PageResponse.of(page, ScanResponse::from);
    }

    @Transactional(readOnly = true)
    public ScanResponse findById(AuthUser caller, Long id) {
        return ScanResponse.from(loadOwned(caller, id));
    }

    @Transactional
    public ScanResponse create(AuthUser caller, ScanRequest req) {
        Scan s = new Scan();
        Long ownerId = req.userId() == null ? caller.id() : req.userId();
        if (!ownerId.equals(caller.id()) && !caller.isAdmin()) {
            throw new ForbiddenException("Only admins can create scans for other users");
        }
        s.setUser(userRepository.findById(ownerId).orElseThrow(() -> new ResourceNotFoundException("User", ownerId)));
        s.setOcrMethod("manual");
        s.setStatus(ScanStatus.COMPLETED);
        apply(s, req);
        return ScanResponse.from(scanRepository.save(s));
    }

    @Transactional
    public ScanResponse update(AuthUser caller, Long id, ScanRequest req) {
        Scan s = loadOwned(caller, id);
        if (req.userId() != null && !req.userId().equals(s.getUser() == null ? null : s.getUser().getId())) {
            if (!caller.isAdmin()) throw new ForbiddenException("Only admins can change the owner of a scan");
            s.setUser(userRepository.findById(req.userId()).orElseThrow(() -> new ResourceNotFoundException("User", req.userId())));
        }
        apply(s, req);
        return ScanResponse.from(scanRepository.saveAndFlush(s));
    }

    @Transactional
    public void delete(AuthUser caller, Long id) {
        scanRepository.delete(loadOwned(caller, id));
    }

    @Transactional(readOnly = true)
    public List<ScanResponse> findUnsafeScans(Long userId, int maxScore) {
        if (!userRepository.existsById(userId)) throw new ResourceNotFoundException("User", userId);
        return scanRepository.findUnsafeScansForUser(userId, maxScore).stream().map(ScanResponse::from).toList();
    }

    @Transactional
    public ScanResult analyzeImage(Long userId, MultipartFile file, String productName) {
        fileStorage.validate(file);
        byte[] bytes;
        try {
            bytes = file.getBytes();
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read uploaded image", e);
        }
        long start = System.currentTimeMillis();
        String path = fileStorage.store(file, bytes);
        VisionService.LabelText label = visionService.readLabel(bytes, file.getContentType());
        return runAnalysis(userId, productName, path, label.text(), label.method(), start);
    }

    @Transactional
    public ScanResult analyzeText(Long userId, String ingredientsText, String productName) {
        return runAnalysis(userId, productName, null, ingredientsText, "manual", System.currentTimeMillis());
    }

    private ScanResult runAnalysis(Long userId, String productName, String imagePath, String text,
                                   String ocrMethod, long start) {
        User user = userId == null ? null
                : userRepository.findById(userId).orElseThrow(() -> new ResourceNotFoundException("User", userId));
        HealthProfile profile = user == null ? null : user.getHealthProfile();
        String profileText = profile == null ? null : profile.toPromptText();

        List<String> detected = visionService.parseIngredients(text);
        List<Ingredient> matched = ingredientService.match(detected);

        String ingredientList = detected.isEmpty() ? text : String.join(", ", detected);
        AiResult ai = aiService.analyzeIngredients(ingredientList, profileText);

        List<String> warnings = new ArrayList<>();
        int score = score(detected, matched, profile, warnings);

        SafetyStatus status;
        String analysis;
        if (ai.fromModel()) {
            analysis = ai.response();
            boolean modelUnsafe = AiInferenceService.verdict(analysis).map("UNSAFE"::equals).orElse(false);
            if (modelUnsafe) score = Math.min(score, 45);
            boolean allergyHit = warnings.stream().anyMatch(w -> w.startsWith("ALLERGY"));
            status = (modelUnsafe || allergyHit || score < 50) ? SafetyStatus.UNSAFE : SafetyStatus.SAFE;
        } else {
            status = detected.isEmpty() ? SafetyStatus.UNKNOWN : (score < 50 ? SafetyStatus.UNSAFE : SafetyStatus.SAFE);
            analysis = knowledgeBaseAnalysis(status, detected, matched, warnings);
        }

        Scan scan = new Scan();
        scan.setUser(user);
        scan.setProductName(productName == null || productName.isBlank() ? null : productName.trim());
        scan.setImagePath(imagePath);
        scan.setExtractedText(text);
        scan.setOcrMethod(ocrMethod);
        scan.setAiAnalysis(analysis);
        scan.setSafetyScore(score);
        scan.setSafetyStatus(status);
        scan.setStatus(detected.isEmpty() ? ScanStatus.FAILED : ScanStatus.COMPLETED);
        scan.setIngredients(new LinkedHashSet<>(matched));
        long elapsed = System.currentTimeMillis() - start;
        scan.setProcessingMs(elapsed);
        scanRepository.save(scan);

        return new ScanResult(scan.getId(), scan.getProductName(), analysis, status, score, warnings, detected,
                matched.stream().map(IngredientResponse::from).toList(), text, ocrMethod,
                ai.fromModel() ? ai.modelUsed() : "knowledge-base (" + ai.modelUsed() + ")",
                profileText != null, elapsed / 1000.0);
    }

    private int score(List<String> detected, List<Ingredient> matched, HealthProfile profile, List<String> warnings) {
        int score = 100;
        for (Ingredient i : matched) {
            if (i.getRiskLevel() == RiskLevel.HIGH) {
                score -= 30;
                warnings.add("HIGH RISK: " + i.getName() + (i.getSideEffects() == null ? "" : " - " + i.getSideEffects()));
            } else if (i.getRiskLevel() == RiskLevel.MEDIUM) {
                score -= 5;
            }
        }
        Set<String> userAllergyHits = new LinkedHashSet<>();
        if (profile != null) {
            for (String allergy : profile.getAllergies()) {
                List<String> words = synonyms(allergy);
                for (String d : detected) {
                    String dl = d.toLowerCase(Locale.ROOT);
                    if (words.stream().anyMatch(dl::contains)) userAllergyHits.add(allergy + " (" + d + ")");
                }
            }
        }
        for (String hit : userAllergyHits) {
            score -= 35;
            warnings.add("ALLERGY: matches your allergy " + hit);
        }
        if (userAllergyHits.isEmpty()) {
            for (Ingredient i : matched) {
                if (i.isAllergen()) {
                    score -= 5;
                    warnings.add("Common allergen: " + i.getName());
                }
            }
        }
        return Math.max(0, Math.min(100, score));
    }

    private static List<String> synonyms(String allergy) {
        String a = allergy.toLowerCase(Locale.ROOT).trim();
        List<String> words = new ArrayList<>(ALLERGY_SYNONYMS.getOrDefault(a, List.of()));
        String singular = a.endsWith("s") ? a.substring(0, a.length() - 1) : a;
        words.add(singular);
        return words;
    }

    private static String knowledgeBaseAnalysis(SafetyStatus status, List<String> detected, List<Ingredient> matched,
                                                List<String> warnings) {
        StringBuilder sb = new StringBuilder("SAFETY STATUS: ").append(status).append("\n\nSAFETY ASSESSMENT:\n");
        if (detected.isEmpty()) {
            sb.append("• No ingredient list could be read from the label\n");
        } else {
            sb.append("• ").append(detected.size()).append(" ingredients detected, ")
                    .append(matched.size()).append(" found in the ingredient database\n");
            if (warnings.isEmpty()) sb.append("• No high-risk ingredients or allergens identified\n");
            warnings.stream().limit(4).forEach(w -> sb.append("• ").append(w).append('\n'));
        }
        sb.append("\nRECOMMENDATIONS:\n");
        if (warnings.stream().anyMatch(w -> w.startsWith("ALLERGY"))) {
            sb.append("• Avoid this product - it contains ingredients you are allergic to\n");
        }
        if (warnings.stream().anyMatch(w -> w.startsWith("HIGH RISK"))) {
            sb.append("• Limit products containing the high-risk additives listed above\n");
        }
        sb.append("• Check the label against your personal allergens\n");
        sb.append("• Consult a healthcare provider for specific dietary concerns\n");
        sb.append("(AI model unavailable - assessment generated from the ingredient database)");
        return sb.toString();
    }

    private void apply(Scan s, ScanRequest req) {
        if (req.productName() != null) s.setProductName(req.productName());
        if (req.extractedText() != null) s.setExtractedText(req.extractedText());
        if (req.aiAnalysis() != null) s.setAiAnalysis(req.aiAnalysis());
        if (req.safetyStatus() != null) s.setSafetyStatus(req.safetyStatus());
        if (req.safetyScore() != null) s.setSafetyScore(req.safetyScore());
        if (req.status() != null) s.setStatus(req.status());
        if (req.ingredientIds() != null) {
            List<Ingredient> found = ingredientRepository.findAllById(req.ingredientIds());
            if (found.size() != new LinkedHashSet<>(req.ingredientIds()).size()) {
                throw new BadRequestException("One or more ingredient ids do not exist");
            }
            s.setIngredients(new LinkedHashSet<>(found));
        }
    }

    private Scan loadOwned(AuthUser caller, Long id) {
        Scan s = scanRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Scan", id));
        boolean owner = s.getUser() != null && s.getUser().getId().equals(caller.id());
        if (!owner && !caller.isAdmin()) throw new ForbiddenException("You can only access your own scans");
        return s;
    }
}
