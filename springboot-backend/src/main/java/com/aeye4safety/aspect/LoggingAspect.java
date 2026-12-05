package com.aeye4safety.aspect;

import jakarta.servlet.http.HttpServletRequest;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.AfterThrowing;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.multipart.MultipartFile;

import java.util.Arrays;
import java.util.stream.Collectors;

@Aspect
@Component
public class LoggingAspect {
    private static final Logger log = LoggerFactory.getLogger(LoggingAspect.class);
    private static final long SLOW_MS = 2000;
    private static final int MAX_ARG_LENGTH = 200;

    @Pointcut("within(com.aeye4safety.controller..*)")
    public void controllerLayer() {}

    @Pointcut("within(com.aeye4safety.service..*)")
    public void serviceLayer() {}

    @Around("controllerLayer()")
    public Object logRequest(ProceedingJoinPoint pjp) throws Throwable {
        HttpServletRequest req = currentRequest();
        String endpoint = req == null ? "?" : req.getMethod() + " " + req.getRequestURI();
        String handler = pjp.getSignature().getDeclaringType().getSimpleName() + "." + pjp.getSignature().getName();
        long start = System.nanoTime();
        try {
            Object result = pjp.proceed();
            long ms = (System.nanoTime() - start) / 1_000_000;
            log.info("[REQUEST] {} -> {} completed in {} ms", endpoint, handler, ms);
            return result;
        } catch (Throwable t) {
            long ms = (System.nanoTime() - start) / 1_000_000;
            log.info("[REQUEST] {} -> {} failed in {} ms with {}", endpoint, handler, ms, t.getClass().getSimpleName());
            throw t;
        }
    }

    @Around("serviceLayer()")
    public Object logServiceCall(ProceedingJoinPoint pjp) throws Throwable {
        String method = pjp.getSignature().getDeclaringType().getSimpleName() + "." + pjp.getSignature().getName();
        if (log.isDebugEnabled()) {
            log.debug("[SERVICE] -> {}({})", method, formatArgs(pjp.getArgs()));
        }
        long start = System.nanoTime();
        Object result = pjp.proceed();
        long ms = (System.nanoTime() - start) / 1_000_000;
        if (ms >= SLOW_MS) {
            log.warn("[SERVICE] <- {} SLOW: {} ms", method, ms);
        } else {
            log.debug("[SERVICE] <- {} {} ms", method, ms);
        }
        return result;
    }

    @AfterThrowing(pointcut = "serviceLayer()", throwing = "ex")
    public void logServiceException(JoinPoint jp, Throwable ex) {
        String method = jp.getSignature().getDeclaringType().getSimpleName() + "." + jp.getSignature().getName();
        log.warn("[EXCEPTION] {} threw {}: {}", method, ex.getClass().getSimpleName(), ex.getMessage());
    }

    private static String formatArgs(Object[] args) {
        return Arrays.stream(args).map(LoggingAspect::formatArg).collect(Collectors.joining(", "));
    }

    private static String formatArg(Object arg) {
        if (arg == null) return "null";
        if (arg instanceof MultipartFile f) {
            return "File[" + f.getOriginalFilename() + ", " + f.getSize() + " bytes]";
        }
        if (arg instanceof byte[] b) return "byte[" + b.length + "]";
        String s = arg.toString().replaceAll("(?i)(password\\w*=)[^,\\]]*", "$1****").replaceAll("\\s+", " ");
        return s.length() > MAX_ARG_LENGTH ? s.substring(0, MAX_ARG_LENGTH) + "..." : s;
    }

    private static HttpServletRequest currentRequest() {
        return RequestContextHolder.getRequestAttributes() instanceof ServletRequestAttributes attrs
                ? attrs.getRequest() : null;
    }
}
