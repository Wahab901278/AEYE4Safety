package com.aeye4safety.exception;

public class VisionException extends RuntimeException {
    public VisionException(String message, Throwable cause) {
        super(message, cause);
    }

    public VisionException(String message) {
        super(message);
    }
}
