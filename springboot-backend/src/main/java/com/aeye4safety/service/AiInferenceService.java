package com.aeye4safety.service;

import com.aeye4safety.dto.InferenceDtos.AiResult;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Service
public class AiInferenceService {
    private static final Pattern STATUS = Pattern.compile("(?i)safety\\s*status\\s*:");
    private static final Pattern ASSESSMENT = Pattern.compile("(?i)safety\\s*assessment\\s*:");
    private static final Pattern VERDICT = Pattern.compile("(?i)safety\\s*status\\s*:\\s*\\**\\s*(UNSAFE|SAFE)");
    private static final List<String> UNWANTED = List.of(
            "If there is no need for recommendations, don't provide them.",
            "If there is no need for recommendations, don't provide them",
            "If there is no need for recommendations, do not provide them.",
            "If there is no need for recommendations, do not provide them",
            "If no recommendations are needed, don't provide them.",
            "If no recommendations are needed, don't provide them",
            "Don't provide recommendations if not needed.",
            "Don't provide recommendations if not needed");

    private final NvidiaAiClient client;

    public AiInferenceService(NvidiaAiClient client) {
        this.client = client;
    }

    public String getUrl() {
        return client.apiUrl();
    }

    public String getModel() {
        return client.model();
    }

    public AiResult analyzeIngredients(String ingredients, String profileText) {
        String personal = profileText == null ? "" : """
                • [Tailor to the user's health profile]
                """;
        String rule = profileText == null ? "" :
                "- Adjust SAFETY STATUS if any ingredient conflicts with the user's health profile: " + profileText + "\n";
        String prompt = """
                You are a nutrition and food safety assistant.

                Ingredients: %s

                Output strictly in this format (exactly once, no extra text):
                SAFETY STATUS: SAFE or UNSAFE

                SAFETY ASSESSMENT:
                • [2–4 concise bullets]

                RECOMMENDATIONS:
                • [2–4 actionable, ingredient-specific steps tied to the assessment]
                %s
                Rules:
                - Start with 'SAFETY STATUS:' on the first line.
                - Use only the three headings above, exactly once, in this order.
                - Do not include any separators like '---', '===', or banners.
                - Do not include any notes, disclaimers, links, or contact information.
                - Every list item must start with '• '.
                %s""".formatted(ingredients, personal, rule);
        long start = System.nanoTime();
        Optional<String> raw = client.complete(prompt);
        double secs = (System.nanoTime() - start) / 1e9;
        if (raw.isEmpty()) {
            return new AiResult(null, "unavailable", secs, false);
        }
        Optional<String> cleaned = cleanAnalysis(raw.get());
        return cleaned.map(c -> new AiResult(c, client.model(), secs, true))
                .orElseGet(() -> new AiResult(null, "malformed-model-output", secs, false));
    }

    public AiResult ask(String prompt) {
        long start = System.nanoTime();
        Optional<String> raw = client.complete(prompt);
        double secs = (System.nanoTime() - start) / 1e9;
        return raw.map(r -> new AiResult(r.trim(), client.model(), secs, true))
                .orElseGet(() -> new AiResult(null, "unavailable", secs, false));
    }

    public static Optional<String> verdict(String analysis) {
        if (analysis == null) return Optional.empty();
        Matcher m = VERDICT.matcher(analysis);
        return m.find() ? Optional.of(m.group(1).toUpperCase()) : Optional.empty();
    }

    public boolean isReachable() {
        return client.isReachable();
    }

    static Optional<String> cleanAnalysis(String raw) {
        String s = raw;
        for (String u : UNWANTED) s = s.replace(u, "").trim();
        Matcher st = STATUS.matcher(s);
        if (st.find()) {
            s = s.substring(st.start()).trim();
        } else {
            Matcher as = ASSESSMENT.matcher(s);
            if (!as.find()) return Optional.empty();
            s = "SAFETY STATUS: SAFE\n\n" + s.substring(as.start()).trim();
        }
        return ASSESSMENT.matcher(s).find() ? Optional.of(s) : Optional.empty();
    }
}
