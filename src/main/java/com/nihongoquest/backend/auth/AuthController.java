package com.nihongoquest.backend.auth;

import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.nihongoquest.backend.auth.AuthDtos.AuthResponse;
import com.nihongoquest.backend.auth.AuthDtos.AuthTokensDto;
import com.nihongoquest.backend.auth.AuthDtos.GoogleLoginRequest;
import com.nihongoquest.backend.auth.AuthDtos.LoginRequest;
import com.nihongoquest.backend.auth.AuthDtos.RefreshRequest;
import com.nihongoquest.backend.auth.AuthDtos.RegisterRequest;
import com.nihongoquest.backend.auth.AuthDtos.UpdateProfileRequest;
import com.nihongoquest.backend.auth.AuthDtos.UserProfileDto;
import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.security.AuthenticatedUser;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {
    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/register")
    public ResponseEntity<AuthResponse> register(@Valid @RequestBody RegisterRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(authService.register(request));
    }

    @PostMapping("/login")
    public AuthResponse login(@Valid @RequestBody LoginRequest request) {
        return authService.login(request);
    }

    @PostMapping("/google")
    public AuthResponse loginWithGoogle(@Valid @RequestBody GoogleLoginRequest request) {
        return authService.loginWithGoogle(request);
    }

    @PostMapping("/refresh")
    public AuthTokensDto refresh(@Valid @RequestBody RefreshRequest request) {
        return authService.refresh(request);
    }

    @PostMapping("/logout")
    public Map<String, String> logout(@RequestBody(required = false) RefreshRequest request) {
        authService.logout(request == null ? null : request.refreshToken());
        return Map.of("status", "logged_out");
    }

    @GetMapping("/me")
    public UserProfileDto me(@AuthenticationPrincipal AuthenticatedUser principal) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        return authService.getCurrentUser(principal.userId());
    }

    @PatchMapping("/me")
    public UserProfileDto updateMe(
            @Valid @RequestBody UpdateProfileRequest request,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        return authService.updateProfile(principal.userId(), request);
    }

    @DeleteMapping("/me")
    public Map<String, String> deleteMe(@AuthenticationPrincipal AuthenticatedUser principal) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        authService.deleteAccount(principal.userId());
        return Map.of("status", "deleted");
    }
}
