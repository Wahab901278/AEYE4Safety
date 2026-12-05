package com.aeye4safety.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.List;

@ConfigurationProperties(prefix = "app")
public record AppProperties(Jwt jwt, Cors cors, String uploadDir, Ai ai) {
    public record Jwt(String secret, long expirationHours) {}

    public record Cors(List<String> allowedOrigins) {}

    public record Ai(String baseUrl, String apiKey, String model, int timeoutSeconds,
                     double temperature, double topP, int maxTokens, int maxImageBytes,
                     boolean demoFallback) {
        public String chatUrl() {
            return trimmedBase() + "/chat/completions";
        }

        public String modelsUrl() {
            return trimmedBase() + "/models";
        }

        public String key() {
            if (apiKey == null) return "";
            String k = apiKey.trim();
            boolean quoted = k.length() >= 2
                    && ((k.startsWith("\"") && k.endsWith("\"")) || (k.startsWith("'") && k.endsWith("'")));
            return quoted ? k.substring(1, k.length() - 1).trim() : k;
        }

        public boolean isConfigured() {
            return !key().isEmpty();
        }

        private String trimmedBase() {
            String b = baseUrl == null || baseUrl.isBlank() ? "https://integrate.api.nvidia.com/v1" : baseUrl.trim();
            return b.endsWith("/") ? b.substring(0, b.length() - 1) : b;
        }
    }
}
