package com.aeye4safety;

import com.aeye4safety.config.AppProperties;
import com.aeye4safety.model.StringListConverter;
import com.aeye4safety.service.AiInferenceService;
import com.aeye4safety.service.NvidiaAiClient;
import com.aeye4safety.service.VisionService;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class ParsingLogicTest {
    private static final AppProperties PROPS = new AppProperties(null, null, "uploads",
            new AppProperties.Ai("https://integrate.api.nvidia.com/v1", "", "nvidia/nemotron-3.5-super-vl-120b-a12b",
                    120, 1.0, 0.95, 16384, 180_000, false));

    private final VisionService vision = new VisionService(new NvidiaAiClient(PROPS), PROPS);

    @Test
    void parsesIngredientSectionFromLabelText() {
        String label = "Nutrition facts 250 kcal\nINGREDIENTS: Wheat flour (55%), Sugar, Palm oil; "
                + "Cocoa 4.5%, Salt. May contain traces of nuts. Best before: see pack";
        List<String> result = vision.parseIngredients(label);
        assertThat(result).contains("Wheat flour (55%)", "Sugar", "Palm oil", "Cocoa 4.5%", "Salt");
        assertThat(result).noneMatch(s -> s.toLowerCase().contains("may contain"));
        assertThat(result).noneMatch(s -> s.toLowerCase().contains("best before"));
    }

    @Test
    void ignoresLinesAfterTheIngredientLine() {
        String label = """
                INGREDIENTS: Puffed Rice, Peanuts, Sugar Powder, Antioxidant (E 319), Iodised Salt
                CONTAINS NUTS, SOYA
                MADE IN FACILITY THAT PROCESSES WHEAT, MILK SOLIDS, NUTS.
                """;
        List<String> result = vision.parseIngredients(label);
        assertThat(result).containsExactly("Puffed Rice", "Peanuts", "Sugar Powder",
                "Antioxidant (E 319)", "Iodised Salt");
    }

    @Test
    void emptyTextGivesNoIngredients() {
        assertThat(vision.parseIngredients("  ")).isEmpty();
    }

    @Test
    void readsModelVerdict() {
        assertThat(AiInferenceService.verdict("SAFETY STATUS: UNSAFE\n\nSAFETY ASSESSMENT:\n• x")).contains("UNSAFE");
        assertThat(AiInferenceService.verdict("Safety status: **SAFE**")).contains("SAFE");
        assertThat(AiInferenceService.verdict("no verdict")).isEmpty();
    }

    @Test
    void stringListConverterRoundTrip() {
        StringListConverter c = new StringListConverter();
        assertThat(c.convertToDatabaseColumn(List.of("Peanuts", " Dairy "))).isEqualTo("Peanuts,Dairy");
        assertThat(c.convertToEntityAttribute("Peanuts, Dairy,,")).containsExactly("Peanuts", "Dairy");
        assertThat(c.convertToDatabaseColumn(List.of())).isNull();
        assertThat(c.convertToEntityAttribute(null)).isEmpty();
    }
}
