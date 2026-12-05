package com.aeye4safety.dto;

import com.aeye4safety.model.Medicine;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class MedicineDtos {
    private MedicineDtos() {}

    public record MedicineRequest(
            @Schema(example = "Paracetamol 500mg Tablet") @NotBlank @Size(max = 200) String name,
            @Schema(example = "PAIN ANALGESICS") @Size(max = 120) String therapeuticClass,
            @Size(max = 200) String actionClass,
            @Schema(example = "Pain relief, Treatment of Fever") @Size(max = 500) String uses,
            @Schema(example = "Nausea, Stomach pain") String sideEffects,
            String substitutes,
            Boolean habitForming) {}

    public record MedicineResponse(Long id, String name, String therapeuticClass, String actionClass, String uses,
                                   String sideEffects, String substitutes, Boolean habitForming) {
        public static MedicineResponse from(Medicine m) {
            return new MedicineResponse(m.getId(), m.getName(), m.getTherapeuticClass(), m.getActionClass(),
                    m.getUses(), m.getSideEffects(), m.getSubstitutes(), m.isHabitForming());
        }
    }
}
