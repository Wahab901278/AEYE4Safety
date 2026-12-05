package com.aeye4safety.service;

import com.aeye4safety.config.AppProperties;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import java.time.Duration;
import java.util.ArrayList;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Component
public class NvidiaAiClient {
    private static final Logger log = LoggerFactory.getLogger(NvidiaAiClient.class);

    private final AppProperties.Ai cfg;
    private final RestClient http;

    public NvidiaAiClient(AppProperties props) {
        this.cfg = props.ai();
        SimpleClientHttpRequestFactory rf = new SimpleClientHttpRequestFactory();
        rf.setConnectTimeout(Duration.ofSeconds(15));
        rf.setReadTimeout(Duration.ofSeconds(cfg.timeoutSeconds()));
        this.http = RestClient.builder().requestFactory(rf).build();
    }

    public String model() {
        return cfg.model();
    }

    public String apiUrl() {
        return cfg.chatUrl();
    }

    public boolean isConfigured() {
        return cfg.isConfigured();
    }

    public Optional<String> complete(String prompt) {
        return complete(prompt, null, null);
    }

    public Optional<String> complete(String prompt, byte[] image, String contentType) {
        if (!isConfigured()) {
            log.warn("NVIDIA_API_KEY is not set - skipping model call");
            return Optional.empty();
        }
        try {
            Map<String, Object> body = http.post().uri(cfg.chatUrl())
                    .header(HttpHeaders.AUTHORIZATION, "Bearer " + cfg.key())
                    .contentType(MediaType.APPLICATION_JSON)
                    .accept(MediaType.APPLICATION_JSON)
                    .body(request(prompt, image, contentType))
                    .retrieve()
                    .body(Map.class);
            return content(body);
        } catch (Exception e) {
            log.warn("NVIDIA model call failed: {}", e.getMessage());
            return Optional.empty();
        }
    }

    public boolean isReachable() {
        if (!isConfigured()) return false;
        try {
            http.get().uri(cfg.modelsUrl())
                    .header(HttpHeaders.AUTHORIZATION, "Bearer " + cfg.key())
                    .retrieve().toBodilessEntity();
            return true;
        } catch (Exception e) {
            log.debug("NVIDIA endpoint probe failed: {}", e.getMessage());
            return false;
        }
    }

    private Map<String, Object> request(String prompt, byte[] image, String contentType) {
        List<Map<String, Object>> parts = new ArrayList<>();
        parts.add(Map.of("type", "text", "text", prompt));
        if (image != null && image.length > 0) {
            parts.add(Map.of("type", "image_url", "image_url", Map.of("url", dataUri(image, contentType))));
        }
        Map<String, Object> req = new LinkedHashMap<>();
        req.put("model", cfg.model());
        req.put("messages", List.of(Map.of("role", "user", "content", parts)));
        req.put("temperature", cfg.temperature());
        req.put("top_p", cfg.topP());
        req.put("max_tokens", cfg.maxTokens());
        req.put("stream", false);

        req.put("chat_template_kwargs", Map.of("enable_thinking", false));
        return req;
    }

    @SuppressWarnings("unchecked")
    private static Optional<String> content(Map<String, Object> body) {
        if (body == null) return Optional.empty();
        Object choices = body.get("choices");
        if (!(choices instanceof List<?> list) || list.isEmpty()) {
            log.warn("Model returned no choices: {}", body.get("error"));
            return Optional.empty();
        }
        Object message = ((Map<String, Object>) list.get(0)).get("message");
        if (!(message instanceof Map<?, ?> m)) return Optional.empty();
        Object text = m.get("content");
        if (text == null) return Optional.empty();
        String s = text.toString().trim();
        return s.isEmpty() ? Optional.empty() : Optional.of(s);
    }

    private String dataUri(byte[] image, String contentType) {
        byte[] bytes = image;
        String type = contentType == null || contentType.isBlank() ? "image/jpeg" : contentType;
        if (bytes.length > cfg.maxImageBytes()) {
            byte[] shrunk = ImageDownscaler.toJpegUnder(bytes, cfg.maxImageBytes());
            if (shrunk != null) {
                bytes = shrunk;
                type = "image/jpeg";
            } else {
                log.warn("Could not shrink the {} byte image below {} bytes - sending as is",
                        bytes.length, cfg.maxImageBytes());
            }
        }
        return "data:" + type + ";base64," + Base64.getEncoder().encodeToString(bytes);
    }
}
