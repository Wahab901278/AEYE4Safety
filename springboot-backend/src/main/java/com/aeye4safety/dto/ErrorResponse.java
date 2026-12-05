package com.aeye4safety.dto;

import java.time.LocalDateTime;
import java.util.Map;

public record ErrorResponse(String error, int status, String path, LocalDateTime timestamp, Map<String, String> details) {
    public static ErrorResponse of(String error, int status, String path) {
        return new ErrorResponse(error, status, path, LocalDateTime.now(), null);
    }
}
