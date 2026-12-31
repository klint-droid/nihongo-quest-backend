package com.nihongoquest.backend.security;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Instant;
import java.util.Base64;
import java.util.Date;
import java.util.UUID;

import javax.crypto.SecretKey;

import org.springframework.stereotype.Service;

import com.nihongoquest.backend.config.JwtProperties;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

@Service
public class JwtService {
    private final SecretKey signingKey;
    private final JwtProperties properties;

    public JwtService(JwtProperties properties) {
        this.properties = properties;
        byte[] keyBytes = properties.secret().getBytes(StandardCharsets.UTF_8);
        if (keyBytes.length < 32) {
            throw new IllegalStateException("app.jwt.secret must be at least 32 bytes long");
        }
        this.signingKey = Keys.hmacShaKeyFor(keyBytes);
    }

    public String createAccessToken(String userId, String email) {
        Instant now = Instant.now();
        Instant expires = now.plusSeconds(properties.accessExpirationSeconds());
        return Jwts.builder()
                .subject(userId)
                .claim("email", email)
                .issuedAt(Date.from(now))
                .expiration(Date.from(expires))
                .signWith(signingKey)
                .compact();
    }

    public Instant accessTokenExpiry() {
        return Instant.now().plusSeconds(properties.accessExpirationSeconds());
    }

    public Instant refreshTokenExpiry() {
        return Instant.now().plusSeconds(properties.refreshExpirationSeconds());
    }

    public String generateOpaqueRefreshToken() {
        return UUID.randomUUID() + "." + UUID.randomUUID();
    }

    public String hashToken(String rawToken) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hashed = digest.digest(rawToken.getBytes(StandardCharsets.UTF_8));
            return Base64.getEncoder().encodeToString(hashed);
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException("SHA-256 algorithm unavailable", ex);
        }
    }

    public AuthenticatedUser parseAccessToken(String token) {
        try {
            Claims claims = Jwts.parser()
                    .verifyWith(signingKey)
                    .build()
                    .parseSignedClaims(token)
                    .getPayload();
            String userId = claims.getSubject();
            String email = claims.get("email", String.class);
            if (userId == null || userId.isBlank()) {
                return null;
            }
            return new AuthenticatedUser(userId, email == null ? "" : email);
        } catch (JwtException | IllegalArgumentException ex) {
            return null;
        }
    }
}
