package com.aeye4safety.controller;

import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.dto.UserDtos.UserCreateRequest;
import com.aeye4safety.dto.UserDtos.UserResponse;
import com.aeye4safety.dto.UserDtos.UserUpdateRequest;
import com.aeye4safety.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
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

import java.util.List;

@RestController
@RequestMapping("/api/users")
@Tag(name = "2. Users (admin)", description = "CRUD on user accounts - ADMIN role required")
public class UserController {
    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping
    @Operation(summary = "List users (paginated)")
    public PageResponse<UserResponse> list(@ParameterObject @PageableDefault(size = 20, sort = "id") Pageable pageable) {
        return userService.findAll(pageable);
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get a user by id")
    public UserResponse get(@PathVariable Long id) {
        return userService.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Create a user")
    public UserResponse create(@Valid @RequestBody UserCreateRequest req) {
        return userService.create(req);
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update a user (null fields unchanged)")
    public UserResponse update(@PathVariable Long id, @Valid @RequestBody UserUpdateRequest req) {
        return userService.update(id, req);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Delete a user (cascades to profile and scans)")
    public void delete(@PathVariable Long id) {
        userService.delete(id);
    }

    @GetMapping("/with-allergy")
    @Operation(summary = "CUSTOM QUERY 4 - users whose health profile lists an allergy",
            description = "Native SQL: users JOIN health_profiles WHERE allergies LIKE %allergen%")
    public List<UserResponse> withAllergy(@RequestParam String allergen) {
        return userService.findUsersWithAllergy(allergen);
    }
}
