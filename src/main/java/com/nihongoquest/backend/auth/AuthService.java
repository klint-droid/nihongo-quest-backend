package com.nihongoquest.backend.auth;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.LocalDate;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.nihongoquest.backend.auth.AuthDtos.AuthResponse;
import com.nihongoquest.backend.auth.AuthDtos.AuthTokensDto;
import com.nihongoquest.backend.auth.AuthDtos.GoogleLoginRequest;
import com.nihongoquest.backend.auth.AuthDtos.LoginRequest;
import com.nihongoquest.backend.auth.AuthDtos.RefreshRequest;
import com.nihongoquest.backend.auth.AuthDtos.RegisterRequest;
import com.nihongoquest.backend.auth.AuthDtos.UpdateProfileRequest;
import com.nihongoquest.backend.auth.AuthDtos.UserProfileDto;
import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.security.JwtService;
import com.nihongoquest.backend.user.RefreshTokenEntity;
import com.nihongoquest.backend.user.RefreshTokenRepository;
import com.nihongoquest.backend.user.UserEntity;
import com.nihongoquest.backend.user.UserRepository;
import com.nihongoquest.backend.user.UserStatsEntity;
import com.nihongoquest.backend.user.UserStatsRepository;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

@Service
public class AuthService {
    private final UserRepository userRepository;
    private final UserStatsRepository userStatsRepository;
    private final RefreshTokenRepository refreshTokenRepository;
    private final JdbcTemplate jdbcTemplate;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final ObjectMapper objectMapper;
    private final String googleClientId;
    private final HttpClient httpClient = HttpClient.newHttpClient();

    public AuthService(
            UserRepository userRepository,
            UserStatsRepository userStatsRepository,
            RefreshTokenRepository refreshTokenRepository,
            JdbcTemplate jdbcTemplate,
            PasswordEncoder passwordEncoder,
            JwtService jwtService,
            ObjectMapper objectMapper,
            @Value("${app.google.client-id:}") String googleClientId
    ) {
        this.userRepository = userRepository;
        this.userStatsRepository = userStatsRepository;
        this.refreshTokenRepository = refreshTokenRepository;
        this.jdbcTemplate = jdbcTemplate;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
        this.objectMapper = objectMapper;
        this.googleClientId = googleClientId == null ? "" : googleClientId.trim();
    }

    @Transactional
    public AuthResponse register(RegisterRequest request) {
        String normalizedEmail = request.email().trim().toLowerCase(Locale.ROOT);
        if (userRepository.existsByEmailIgnoreCase(normalizedEmail)) {
            throw new ApiException(HttpStatus.CONFLICT, "EMAIL_EXISTS", "An account with this email already exists.");
        }

        UserEntity user = new UserEntity();
        user.setId("usr-" + UUID.randomUUID());
        user.setDisplayName(request.displayName().trim());
        user.setUsername(generateUniqueUsername(normalizedEmail));
        user.setEmail(normalizedEmail);
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        user.setJoinedDate(LocalDate.now());
        userRepository.save(user);

        UserStatsEntity stats = new UserStatsEntity();
        stats.setUserId(user.getId());
        userStatsRepository.save(stats);

        return new AuthResponse(UserProfileDto.from(user), issueTokens(user));
    }

    @Transactional
    public AuthResponse login(LoginRequest request) {
        String normalizedEmail = request.email().trim().toLowerCase(Locale.ROOT);
        UserEntity user = userRepository.findByEmailIgnoreCase(normalizedEmail)
                .orElseThrow(() -> new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_CREDENTIALS", "Invalid email or password."));

        if (user.getPasswordHash() == null || !passwordEncoder.matches(request.password(), user.getPasswordHash())) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_CREDENTIALS", "Invalid email or password.");
        }

        return new AuthResponse(UserProfileDto.from(user), issueTokens(user));
    }

    @Transactional
    public AuthResponse loginWithGoogle(GoogleLoginRequest request) {
        if (googleClientId.isBlank()) {
            throw new ApiException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "GOOGLE_AUTH_NOT_CONFIGURED",
                    "Google Sign-In is not configured on the server yet. Add GOOGLE_CLIENT_ID to backend/.env."
            );
        }

        try {
            String encoded = URLEncoder.encode(request.idToken(), StandardCharsets.UTF_8);
            HttpRequest httpRequest = HttpRequest.newBuilder()
                    .uri(URI.create("https://oauth2.googleapis.com/tokeninfo?id_token=" + encoded))
                    .GET()
                    .build();
            HttpResponse<String> response = httpClient.send(httpRequest, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() != 200) {
                throw new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_GOOGLE_TOKEN", "Google sign-in token could not be verified.");
            }

            Map<String, Object> claims = objectMapper.readValue(response.body(), new TypeReference<Map<String, Object>>() {});
            String aud = String.valueOf(claims.getOrDefault("aud", ""));
            String email = String.valueOf(claims.getOrDefault("email", "")).trim().toLowerCase(Locale.ROOT);
            String sub = String.valueOf(claims.getOrDefault("sub", "")).trim();
            String emailVerified = String.valueOf(claims.getOrDefault("email_verified", "false"));
            String name = String.valueOf(claims.getOrDefault("name", "")).trim();

            if (!googleClientId.equals(aud) || email.isBlank() || sub.isBlank() || !"true".equalsIgnoreCase(emailVerified)) {
                throw new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_GOOGLE_TOKEN", "Google token does not match this application.");
            }

            UserEntity user = userRepository.findByEmailIgnoreCase(email).orElseGet(() -> {
                UserEntity created = new UserEntity();
                created.setId("usr-" + UUID.randomUUID());
                created.setDisplayName(name.isBlank() ? email.split("@")[0] : name);
                created.setUsername(generateUniqueUsername(email));
                created.setEmail(email);
                created.setPasswordHash(null);
                created.setAuthProvider("google");
                created.setProviderSub(sub);
                created.setJoinedDate(LocalDate.now());
                userRepository.save(created);

                UserStatsEntity stats = new UserStatsEntity();
                stats.setUserId(created.getId());
                userStatsRepository.save(stats);
                return created;
            });

            return new AuthResponse(UserProfileDto.from(user), issueTokens(user));
        } catch (ApiException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "GOOGLE_VERIFY_FAILED", "Could not verify Google account.");
        }
    }

    @Transactional
    public AuthTokensDto refresh(RefreshRequest request) {
        String hash = jwtService.hashToken(request.refreshToken());
        RefreshTokenEntity stored = refreshTokenRepository.findByTokenHash(hash)
                .orElseThrow(() -> new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_REFRESH_TOKEN", "Session expired. Please sign in again."));

        if (stored.isRevoked() || stored.getExpiresAt().isBefore(Instant.now())) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_REFRESH_TOKEN", "Session expired. Please sign in again.");
        }

        stored.setRevoked(true);
        refreshTokenRepository.save(stored);

        UserEntity user = userRepository.findById(stored.getUserId())
                .orElseThrow(() -> new ApiException(HttpStatus.UNAUTHORIZED, "USER_NOT_FOUND", "Account no longer exists."));

        return issueTokens(user);
    }

    @Transactional
    public void logout(String refreshToken) {
        if (refreshToken == null || refreshToken.isBlank()) {
            return;
        }
        String hash = jwtService.hashToken(refreshToken);
        refreshTokenRepository.findByTokenHash(hash).ifPresent(token -> {
            token.setRevoked(true);
            refreshTokenRepository.save(token);
        });
    }

    @Transactional(readOnly = true)
    public UserProfileDto getCurrentUser(String userId) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "USER_NOT_FOUND", "User profile not found."));
        return UserProfileDto.from(user);
    }

    @Transactional
    public UserProfileDto updateProfile(String userId, UpdateProfileRequest request) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "USER_NOT_FOUND", "User profile not found."));

        if (request.displayName() != null && !request.displayName().isBlank()) {
            user.setDisplayName(request.displayName().trim());
        }
        if (request.avatarEmoji() != null && !request.avatarEmoji().isBlank()) {
            user.setAvatarEmoji(request.avatarEmoji().trim());
        }
        if (request.dailyGoalMinutes() != null && request.dailyGoalMinutes() >= 5 && request.dailyGoalMinutes() <= 120) {
            user.setDailyGoalMinutes(request.dailyGoalMinutes());
        }
        if (request.dailyXpTarget() != null && request.dailyXpTarget() >= 10 && request.dailyXpTarget() <= 500) {
            user.setDailyXpTarget(request.dailyXpTarget());
        }
        userRepository.save(user);
        return UserProfileDto.from(user);
    }

    @Transactional
    public void deleteAccount(String userId) {
        if (!userRepository.existsById(userId)) {
            throw new ApiException(HttpStatus.NOT_FOUND, "USER_NOT_FOUND", "Account no longer exists.");
        }
        // Delete child records explicitly so cleanup is guaranteed on both MySQL and TiDB Cloud.
        jdbcTemplate.update("DELETE FROM speaking_attempts WHERE user_id = ?", userId);
        jdbcTemplate.update("DELETE FROM vocabulary_progress WHERE user_id = ?", userId);
        jdbcTemplate.update("DELETE FROM writing_attempts WHERE user_id = ?", userId);
        jdbcTemplate.update("DELETE FROM user_lesson_progress WHERE user_id = ?", userId);
        jdbcTemplate.update("DELETE FROM refresh_tokens WHERE user_id = ?", userId);
        jdbcTemplate.update("DELETE FROM user_stats WHERE user_id = ?", userId);
        userRepository.deleteById(userId);
    }

    private AuthTokensDto issueTokens(UserEntity user) {
        String accessToken = jwtService.createAccessToken(user.getId(), user.getEmail());
        String rawRefresh = jwtService.generateOpaqueRefreshToken();

        RefreshTokenEntity entity = new RefreshTokenEntity();
        entity.setId("rt-" + UUID.randomUUID());
        entity.setUserId(user.getId());
        entity.setTokenHash(jwtService.hashToken(rawRefresh));
        entity.setExpiresAt(jwtService.refreshTokenExpiry());
        entity.setRevoked(false);
        refreshTokenRepository.save(entity);

        return new AuthTokensDto(accessToken, rawRefresh, jwtService.accessTokenExpiry().toString());
    }

    private String generateUniqueUsername(String email) {
        String base = email.split("@")[0].replaceAll("[^a-zA-Z0-9_]", "_");
        if (base.isBlank()) {
            base = "learner";
        }
        String candidate = base.length() > 40 ? base.substring(0, 40) : base;
        if (!userRepository.existsByUsernameIgnoreCase(candidate)) {
            return candidate;
        }
        return candidate + "_" + UUID.randomUUID().toString().substring(0, 6);
    }
}
