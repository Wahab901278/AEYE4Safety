package com.aeye4safety.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirements;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api")
@Tag(name = "8. Health", description = "Service health")
public class HealthController {
    @GetMapping("/health")
    @SecurityRequirements
    @Operation(summary = "API health check")
    public Map<String, String> health() {
        return Map.of("status", "healthy", "message", "A-Eye Safety4U API is running");
    }

    @GetMapping("/version")
    @SecurityRequirements
    @Operation(summary = "API version")
    public Map<String, String> version() {
        return Map.of("version", "1.0.0", "name", "A-Eye Safety4U API (Spring Boot)");
    }
}
