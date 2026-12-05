package com.aeye4safety.dto;

import com.aeye4safety.model.Ingredient;
import com.aeye4safety.model.RiskLevel;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public final class IngredientDtos {
    private IngredientDtos() {}

    public record IngredientRequest(
            @Schema(example = "Aspartame") @NotBlank @Size(max = 150) String name,
            @Schema(example = "Sweetener") @NotBlank @Size(max = 60) String category,
            @Schema(example = "HIGH") @NotNull RiskLevel riskLevel,
            @Schema(example = "false") Boolean isAllergen,
            @Size(max = 500) String description,
            String sideEffects) {}

    public record IngredientResponse(Long id, String name, String category, RiskLevel riskLevel,
                                     Boolean isAllergen, String description, String sideEffects) {
        public static IngredientResponse from(Ingredient i) {
            return new IngredientResponse(i.getId(), i.getName(), i.getCategory(), i.getRiskLevel(),
                    i.isAllergen(), i.getDescription(), i.getSideEffects());
        }
    }

    public record CategoryCount(String category, Long count) {}
}
