package com.aeye4safety.security;

import com.aeye4safety.model.Role;

public record AuthUser(Long id, String username, Role role) {
    public boolean isAdmin() {
        return role == Role.ADMIN;
    }
}
