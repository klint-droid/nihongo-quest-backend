package com.nihongoquest.backend.security;

public record AuthenticatedUser(String userId, String email) {
}
