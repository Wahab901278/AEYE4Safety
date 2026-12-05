package com.aeye4safety.service;

import com.aeye4safety.config.AppProperties;
import com.aeye4safety.exception.VisionException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

@Service
public class VisionService {
    public static final String DEMO_TEXT =
            "Demo ingredients: Sugar, Wheat flour, Vegetable oil, Salt, Artificial flavoring";

    private static final String NOT_FOUND = "NO_INGREDIENTS_FOUND";

    public static final String METHOD_MODEL = "nemotron_vl";
    public static final String METHOD_DEMO = "demo_fallback";

    private static final Logger log = LoggerFactory.getLogger(VisionService.class);

    private static final String READ_PROMPT = """
            You are reading a photograph of a packaged food or medicine label.

            Transcribe the ingredient list exactly as it is printed on the package.

            Rules:
            - Output the label text only: no commentary, no markdown, no code fences.
            - Line 1 must be 'INGREDIENTS:' followed by every ingredient, separated by commas,
              in the printed order, all on that single line.
            - Keep percentages, E-numbers and bracketed sub-ingredients exactly as printed.
            - If the label repeats the ingredients in several languages, transcribe only the
              English version; never translate and never output the same list twice.
            - Put any 'Contains ...', 'May contain ...' or factory allergen advice on its own
              line after the ingredients, not on line 1.
            - Do not invent or complete ingredients that you cannot read.
            - If the image shows no ingredient list at all, reply with exactly: %s
            """.formatted(NOT_FOUND);

    private static final List<String> START_KEYWORDS = List.of(
            "ingredients list:", "ingredient list:", "ingredients:", "ingredient:", "contains the following:",
            "contains:", "composition:", "made with:", "includes:", "demo ingredients:");

    private static final List<String> EXCLUDE = List.of(
            "may contain", "allergen information", "allergen advice", "nutritional information",
            "nutrition facts", "storage instructions", "store in", "best before", "use by",
            "net weight", "net wt", "manufactured by", "manufactured in", "made in", "processed in",
            "distributed by", "product of", "keep refrigerated");

    private final NvidiaAiClient client;
    private final AppProperties.Ai cfg;

    public record LabelText(String text, String method) {}

    public VisionService(NvidiaAiClient client, AppProperties props) {
        this.client = client;
        this.cfg = props.ai();
    }

    public boolean isConfigured() {
        return client.isConfigured();
    }

    public LabelText readLabel(byte[] imageBytes, String contentType) {
        String reason;
        Optional<String> answer = client.complete(READ_PROMPT, imageBytes, contentType);
        if (answer.isEmpty()) {
            reason = client.isConfigured()
                    ? "the vision model did not return any text"
                    : "NVIDIA_API_KEY is not configured";
        } else {
            String text = answer.get().trim();
            if (!text.contains(NOT_FOUND) && !text.isBlank()) {
                return new LabelText(text, METHOD_MODEL);
            }
            reason = "no ingredient list is visible in the image";
        }
        if (cfg.demoFallback()) {
            log.warn("Label reading failed ({}), using demo fallback text", reason);
            return new LabelText(DEMO_TEXT, METHOD_DEMO);
        }
        throw new VisionException("Could not extract text from the image - " + reason);
    }

    public List<String> parseIngredients(String text) {
        if (text == null || text.isBlank()) return List.of();
        String lower = text.toLowerCase(Locale.ROOT);
        String section = text;
        for (String kw : START_KEYWORDS) {
            int pos = lower.indexOf(kw);
            if (pos >= 0) {
                int from = pos + kw.length();
                int eol = text.indexOf('\n', from);
                section = eol < 0 ? text.substring(from) : text.substring(from, eol);
                break;
            }
        }
        section = section.replaceAll("\\s+", " ").trim();

        List<String> out = new ArrayList<>();

        for (String part : section.split("[,;]|\\.(?!\\d)|\\[|]")) {
            String p = part.replaceAll("^[\\s:*-]+|[\\s:*-]+$", "").trim();
            if (p.length() <= 2) continue;
            String pl = p.toLowerCase(Locale.ROOT);
            if (EXCLUDE.stream().anyMatch(pl::contains)) continue;
            if (p.length() > 80) continue;
            out.add(p);
        }
        return out.stream().distinct().toList();
    }

    public List<String> lines(String text) {
        return text == null ? List.of() : Arrays.stream(text.split("\\R")).map(String::trim).filter(s -> !s.isEmpty()).toList();
    }
}
