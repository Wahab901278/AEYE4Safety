package com.aeye4safety.controller;

import com.aeye4safety.dto.MedicineDtos.MedicineRequest;
import com.aeye4safety.dto.MedicineDtos.MedicineResponse;
import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.service.MedicineService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/medicines")
@Tag(name = "4. Medicines", description = "Medicine knowledge base. Read: any user; write: ADMIN")
public class MedicineController {
    private final MedicineService service;

    public MedicineController(MedicineService service) {
        this.service = service;
    }

    @GetMapping
    @Operation(summary = "List medicines (paginated)")
    public PageResponse<MedicineResponse> list(@ParameterObject @PageableDefault(size = 20, sort = "name") Pageable pageable) {
        return service.findAll(pageable);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get a medicine by id")
    public MedicineResponse get(@PathVariable Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Create a medicine (ADMIN)")
    public MedicineResponse create(@Valid @RequestBody MedicineRequest req) {
        return service.create(req);
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update a medicine (ADMIN)")
    public MedicineResponse update(@PathVariable Long id, @Valid @RequestBody MedicineRequest req) {
        return service.update(id, req);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Delete a medicine (ADMIN)")
    public void delete(@PathVariable Long id) {
        service.delete(id);
    }

    @GetMapping("/search")
    @Operation(summary = "CUSTOM QUERY 2 - search medicines by name, use or side effect",
            description = "JPQL LIKE on name, uses and side_effects (case-insensitive)")
    public PageResponse<MedicineResponse> search(@RequestParam String keyword,
                                                 @ParameterObject @PageableDefault(size = 20) Pageable pageable) {
        return service.search(keyword, pageable);
    }
}
