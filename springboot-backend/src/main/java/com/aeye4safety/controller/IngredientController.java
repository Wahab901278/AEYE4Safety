package com.aeye4safety.controller;

import com.aeye4safety.dto.IngredientDtos.CategoryCount;
import com.aeye4safety.dto.IngredientDtos.IngredientRequest;
import com.aeye4safety.dto.IngredientDtos.IngredientResponse;
import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.model.RiskLevel;
import com.aeye4safety.service.IngredientService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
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
@RequestMapping("/api/ingredients")
@Tag(name = "3. Ingredients", description = "Ingredient knowledge base. Read: any user; write: ADMIN")
public class IngredientController {
    private final IngredientService service;

    public IngredientController(IngredientService service) {
        this.service = service;
    }

    @GetMapping
    @Operation(summary = "List ingredients (paginated)")
    public PageResponse<IngredientResponse> list(@ParameterObject @PageableDefault(size = 20, sort = "name") Pageable pageable) {
        return service.findAll(pageable);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get an ingredient by id")
    public IngredientResponse get(@PathVariable Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Create an ingredient (ADMIN)")
    public IngredientResponse create(@Valid @RequestBody IngredientRequest req) {
        return service.create(req);
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update an ingredient (ADMIN)")
    public IngredientResponse update(@PathVariable Long id, @Valid @RequestBody IngredientRequest req) {
        return service.update(id, req);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Delete an ingredient (ADMIN)")
    public void delete(@PathVariable Long id) {
        service.delete(id);
    }

    @GetMapping("/filter")
    @Operation(summary = "CUSTOM QUERY 1 - ingredients by risk level and allergen flag",
            description = "JPQL: SELECT i FROM Ingredient i WHERE i.riskLevel = :risk AND i.allergen = :allergen")
    public List<IngredientResponse> filter(@RequestParam RiskLevel risk, @RequestParam(defaultValue = "false") boolean allergen) {
        return service.findByRiskLevelAndAllergen(risk, allergen);
    }

    @GetMapping("/stats/by-category")
    @Operation(summary = "CUSTOM QUERY 5 - number of ingredients per category",
            description = "JPQL aggregate: SELECT i.category, COUNT(i) ... GROUP BY i.category")
    public List<CategoryCount> byCategory() {
        return service.countByCategory();
    }
}
