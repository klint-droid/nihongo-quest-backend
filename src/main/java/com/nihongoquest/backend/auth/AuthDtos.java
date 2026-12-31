package com.nihongoquest.backend.auth;

import com.nihongoquest.backend.user.UserEntity;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public final class AuthDtos {
    private AuthDtos() {}

    public record LoginRequest(
            @NotBlank(message = "Email is required")
            @Email(message = "Enter a valid email address")
            String email,
            @NotBlank(message = "Password is required")
            @Size(min = 6, message = "Password must be at least 6 characters")
            String password
    ) {}

    public record RegisterRequest(
            @NotBlank(message = "Display name is required")
            @Size(min = 2, max = 100, message = "Display name must be between 2 and 100 characters")
            String displayName,
            @NotBlank(message = "Email is required")
            @Email(message = "Enter a valid email address")
            String email,
            @NotBlank(message = "Password is required")
            @Size(min = 6, message = "Password must be at least 6 characters")
            String password
    ) {}

    public record RefreshRequest(
            @NotBlank(message = "Refresh token is required")
            String refreshToken
    ) {}

    public record UpdateProfileRequest(
            @Size(min = 2, max = 100, message = "Display name must be between 2 and 100 characters")
            String displayName,
            @Size(max = 16)
            String avatarEmoji,
            Integer dailyGoalMinutes,
            Integer dailyXpTarget
    ) {}

    public record GoogleLoginRequest(
            @NotBlank(message = "Google ID token is required")
            String idToken
    ) {}

    public record UserProfileDto(
            String id,
            String displayName,
            String username,
            String email,
            String avatarEmoji,
            String levelTitle,
            String joinedDate,
            int dailyGoalMinutes,
            int dailyXpTarget,
            String experienceLevel
    ) {
        public static UserProfileDto from(UserEntity user) {
            return new UserProfileDto(
                    user.getId(),
                    user.getDisplayName(),
                    user.getUsername(),
                    user.getEmail(),
                    user.getAvatarEmoji(),
                    user.getLevelTitle(),
                    user.getJoinedDate().toString(),
                    user.getDailyGoalMinutes(),
                    user.getDailyXpTarget(),
                    user.getExperienceLevel()
            );
        }
    }

    public record AuthTokensDto(
            String accessToken,
            String refreshToken,
            String expiresAt
    ) {}

    public record AuthResponse(
            UserProfileDto user,
            AuthTokensDto tokens
    ) {}
}
