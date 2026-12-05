package com.aeye4safety.service;

import com.aeye4safety.config.AppProperties;
import com.aeye4safety.exception.BadRequestException;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

@Service
public class FileStorageService {
    private static final Set<String> ALLOWED = Set.of("png", "jpg", "jpeg", "gif", "bmp", "tiff", "webp");

    private final Path root;

    public FileStorageService(AppProperties props) {
        this.root = Path.of(props.uploadDir()).toAbsolutePath().normalize();
    }

    public void validate(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new BadRequestException("No image file provided");
        }
        String ext = StringUtils.getFilenameExtension(file.getOriginalFilename());
        if (ext == null || !ALLOWED.contains(ext.toLowerCase(Locale.ROOT))) {
            throw new BadRequestException("Invalid file type. Allowed: " + String.join(", ", ALLOWED));
        }
    }

    public String store(MultipartFile file, byte[] bytes) {
        try {
            Files.createDirectories(root);
            String clean = StringUtils.cleanPath(file.getOriginalFilename() == null ? "image" : file.getOriginalFilename())
                    .replaceAll("[^A-Za-z0-9._-]", "_");
            String name = UUID.randomUUID() + "_" + clean;
            Path target = root.resolve(name).normalize();
            if (!target.startsWith(root)) throw new BadRequestException("Invalid file name");
            Files.write(target, bytes);
            return root.getFileName() + "/" + name;
        } catch (IOException e) {
            throw new UncheckedIOException("Could not store uploaded image", e);
        }
    }
}
