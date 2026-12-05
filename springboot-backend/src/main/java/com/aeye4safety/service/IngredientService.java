package com.aeye4safety.service;

import com.aeye4safety.dto.IngredientDtos.CategoryCount;
import com.aeye4safety.dto.IngredientDtos.IngredientRequest;
import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.Ingredient;
import com.aeye4safety.model.RiskLevel;
import com.aeye4safety.repository.IngredientRepository;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

@Service
public class IngredientService {
    private final IngredientRepository repo;

    public IngredientService(IngredientRepository repo) {
        this.repo = repo;
    }

    @Transactional(readOnly = true)
    public PageResponse<IngredientResponse> findAll(Pageable pageable) {
        return PageResponse.of(repo.findAll(pageable), IngredientResponse::from);
    }

    @Transactional(readOnly = true)
    public IngredientResponse findById(Long id) {
        return IngredientResponse.from(load(id));
    }

    @Transactional
    public IngredientResponse create(IngredientRequest req) {
        if (repo.existsByNameIgnoreCase(req.name().trim())) {
            throw new BadRequestException("Ingredient '" + req.name() + "' already exists");
        }
        Ingredient i = new Ingredient();
        apply(i, req);
        return IngredientResponse.from(repo.save(i));
    }

    @Transactional
    public IngredientResponse update(Long id, IngredientRequest req) {
        Ingredient i = load(id);
        repo.findByNameIgnoreCase(req.name().trim())
                .filter(other -> !other.getId().equals(id))
                .ifPresent(other -> { throw new BadRequestException("Ingredient '" + req.name() + "' already exists"); });
        apply(i, req);
        return IngredientResponse.from(repo.saveAndFlush(i));
    }

    @Transactional
    public void delete(Long id) {
        repo.delete(load(id));
    }

    @Transactional(readOnly = true)
    public List<IngredientResponse> findByRiskLevelAndAllergen(RiskLevel risk, boolean allergen) {
        return repo.findByRiskLevelAndAllergen(risk, allergen).stream().map(IngredientResponse::from).toList();
    }

    @Transactional(readOnly = true)
    public List<CategoryCount> countByCategory() {
        return repo.countByCategory().stream()
                .map(r -> new CategoryCount((String) r[0], ((Number) r[1]).longValue()))
                .toList();
    }

    @Transactional(readOnly = true)
    public List<Ingredient> match(List<String> detected) {
        List<Ingredient> all = repo.findAll();
        Set<Ingredient> result = new LinkedHashSet<>();
        for (String raw : detected) {
            String d = normalise(raw);
            if (d.length() < 3) continue;
            List<Ingredient> hits = new ArrayList<>();
            for (Ingredient ing : all) {
                String name = ing.getName().toLowerCase(Locale.ROOT);
                if (d.equals(name)) {
                    hits.clear();
                    hits.add(ing);
                    break;
                }
                if ((name.length() >= 3 && containsWord(d, name)) || (d.length() >= 4 && containsWord(name, d))) {
                    hits.add(ing);
                }
            }
            result.addAll(hits);
        }
        return new ArrayList<>(result);
    }

    static String normalise(String s) {
        return s.toLowerCase(Locale.ROOT)
                .replaceAll("\\(.*?\\)", " ")
                .replaceAll("[0-9]+(\\.[0-9]+)?\\s*%", " ")
                .replaceAll("[^a-z\\s-]", " ")
                .replaceAll("\\s+", " ")
                .trim();
    }

    private static boolean containsWord(String haystack, String needle) {
        return Pattern.compile("(^|\\W)" + Pattern.quote(needle) + "s?(\\W|$)").matcher(haystack).find();
    }

    private void apply(Ingredient i, IngredientRequest req) {
        i.setName(req.name().trim());
        i.setCategory(req.category().trim());
        i.setRiskLevel(req.riskLevel());
        i.setAllergen(Boolean.TRUE.equals(req.isAllergen()));
        i.setDescription(req.description());
        i.setSideEffects(req.sideEffects());
    }

    private Ingredient load(Long id) {
        return repo.findById(id).orElseThrow(() -> new ResourceNotFoundException("Ingredient", id));
    }
}
