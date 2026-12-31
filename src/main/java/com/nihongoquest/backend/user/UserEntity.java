package com.nihongoquest.backend.user;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "users")
public class UserEntity {

    @Id
    private String id;

    @Column(name = "display_name", nullable = false, length = 100)
    private String displayName;

    @Column(nullable = false, unique = true, length = 60)
    private String username;

    @Column(nullable = false, unique = true, length = 160)
    private String email;

    @Column(name = "password_hash", length = 255)
    private String passwordHash;

    @Column(name = "auth_provider", nullable = false, length = 32)
    private String authProvider = "local";

    @Column(name = "provider_sub", length = 160)
    private String providerSub;

    @Column(name = "avatar_emoji", nullable = false, length = 16)
    private String avatarEmoji = "🦊";

    @Column(name = "level_title", nullable = false, length = 80)
    private String levelTitle = "Hiragana Explorer";

    @Column(name = "experience_level", nullable = false, length = 40)
    private String experienceLevel = "complete_beginner";

    @Column(name = "daily_goal_minutes", nullable = false)
    private int dailyGoalMinutes = 10;

    @Column(name = "daily_xp_target", nullable = false)
    private int dailyXpTarget = 40;

    @Column(name = "joined_date", nullable = false)
    private LocalDate joinedDate;

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getDisplayName() { return displayName; }
    public void setDisplayName(String displayName) { this.displayName = displayName; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }

    public String getAuthProvider() { return authProvider; }
    public void setAuthProvider(String authProvider) { this.authProvider = authProvider; }

    public String getProviderSub() { return providerSub; }
    public void setProviderSub(String providerSub) { this.providerSub = providerSub; }

    public String getAvatarEmoji() { return avatarEmoji; }
    public void setAvatarEmoji(String avatarEmoji) { this.avatarEmoji = avatarEmoji; }

    public String getLevelTitle() { return levelTitle; }
    public void setLevelTitle(String levelTitle) { this.levelTitle = levelTitle; }

    public String getExperienceLevel() { return experienceLevel; }
    public void setExperienceLevel(String experienceLevel) { this.experienceLevel = experienceLevel; }

    public int getDailyGoalMinutes() { return dailyGoalMinutes; }
    public void setDailyGoalMinutes(int dailyGoalMinutes) { this.dailyGoalMinutes = dailyGoalMinutes; }

    public int getDailyXpTarget() { return dailyXpTarget; }
    public void setDailyXpTarget(int dailyXpTarget) { this.dailyXpTarget = dailyXpTarget; }

    public LocalDate getJoinedDate() { return joinedDate; }
    public void setJoinedDate(LocalDate joinedDate) { this.joinedDate = joinedDate; }
}
