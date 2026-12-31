package com.nihongoquest.backend.progress;

import java.time.DayOfWeek;
import java.time.Instant;
import java.time.LocalDate;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.user.UserEntity;
import com.nihongoquest.backend.user.UserRepository;
import com.nihongoquest.backend.user.UserStatsEntity;
import com.nihongoquest.backend.user.UserStatsRepository;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;

@Service
public class ProgressService {
    private final UserRepository userRepository;
    private final UserStatsRepository userStatsRepository;
    private final JdbcTemplate jdbcTemplate;

    public ProgressService(
            UserRepository userRepository,
            UserStatsRepository userStatsRepository,
            JdbcTemplate jdbcTemplate
    ) {
        this.userRepository = userRepository;
        this.userStatsRepository = userStatsRepository;
        this.jdbcTemplate = jdbcTemplate;
    }

    public record GamificationStatsDto(
            int totalXp,
            int todayXp,
            int dailyXpTarget,
            int currentStreak,
            int bestStreak,
            int hearts,
            int maxHearts,
            int lessonsCompleted,
            int wordsLearned
    ) {}

    public record WeeklyActivityDayDto(
            String date,
            String day,
            int xp,
            boolean isToday
    ) {}

    public record CompleteLessonRequest(
            @Min(0) @Max(100) int accuracyPercent,
            @Min(0) @Max(200) int xpEarned
    ) {}

    public record AchievementDto(
            String id,
            String title,
            String description,
            String icon,
            int progress,
            int target,
            boolean unlocked,
            int xpBonus,
            String category
    ) {}

    public record DailyChallengeDto(
            String id,
            String title,
            String description,
            int xpReward,
            int completed,
            int target,
            String route
    ) {}

    public record SyncOperationRequest(
            @NotBlank String id,
            @NotBlank String type,
            Map<String, Object> payload
    ) {}

    @Transactional(readOnly = true)
    public GamificationStatsDto getStats(String userId) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "USER_NOT_FOUND", "User not found."));
        UserStatsEntity stats = userStatsRepository.findById(userId).orElseGet(() -> {
            UserStatsEntity empty = new UserStatsEntity();
            empty.setUserId(userId);
            return empty;
        });

        int todayXp = LocalDate.now().equals(stats.getLastStudyDate()) ? stats.getTodayXp() : 0;
        return new GamificationStatsDto(
                stats.getTotalXp(),
                todayXp,
                user.getDailyXpTarget(),
                stats.getCurrentStreak(),
                stats.getBestStreak(),
                stats.getHearts(),
                stats.getMaxHearts(),
                stats.getLessonsCompleted(),
                stats.getWordsLearned()
        );
    }

    @Transactional
    public GamificationStatsDto completeLesson(String userId, String lessonId, CompleteLessonRequest request) {
        UserStatsEntity stats = userStatsRepository.findById(userId).orElseGet(() -> {
            UserStatsEntity created = new UserStatsEntity();
            created.setUserId(userId);
            return created;
        });

        Integer existing = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM user_lesson_progress WHERE user_id = ? AND lesson_id = ? AND status = 'completed'",
                Integer.class,
                userId,
                lessonId
        );
        boolean alreadyCompleted = existing != null && existing > 0;

        jdbcTemplate.update(
                """
                INSERT INTO user_lesson_progress (user_id, lesson_id, status, best_accuracy, xp_earned, completed_at)
                VALUES (?, ?, 'completed', ?, ?, ?)
                ON DUPLICATE KEY UPDATE
                    status = 'completed',
                    best_accuracy = GREATEST(best_accuracy, VALUES(best_accuracy)),
                    xp_earned = GREATEST(xp_earned, VALUES(xp_earned)),
                    completed_at = VALUES(completed_at)
                """,
                userId,
                lessonId,
                request.accuracyPercent(),
                request.xpEarned(),
                Instant.now()
        );

        LocalDate today = LocalDate.now();
        if (stats.getLastStudyDate() == null) {
            stats.setCurrentStreak(1);
            stats.setTodayXp(request.xpEarned());
        } else if (stats.getLastStudyDate().equals(today)) {
            stats.setTodayXp(stats.getTodayXp() + request.xpEarned());
        } else if (stats.getLastStudyDate().equals(today.minusDays(1))) {
            stats.setCurrentStreak(stats.getCurrentStreak() + 1);
            stats.setTodayXp(request.xpEarned());
        } else {
            stats.setCurrentStreak(1);
            stats.setTodayXp(request.xpEarned());
        }

        stats.setBestStreak(Math.max(stats.getBestStreak(), stats.getCurrentStreak()));
        stats.setTotalXp(stats.getTotalXp() + request.xpEarned());
        stats.setLastStudyDate(today);
        if (!alreadyCompleted) {
            stats.setLessonsCompleted(stats.getLessonsCompleted() + 1);
            stats.setWordsLearned(stats.getWordsLearned() + 3);
        }
        userStatsRepository.save(stats);

        return getStats(userId);
    }

    @Transactional(readOnly = true)
    public List<WeeklyActivityDayDto> getWeeklyActivity(String userId) {
        LocalDate today = LocalDate.now();
        LocalDate monday = today.with(DayOfWeek.MONDAY);
        LocalDate sunday = monday.plusDays(6);

        Map<LocalDate, Integer> xpByDate = new HashMap<>();
        jdbcTemplate.query(
                """
                SELECT DATE(completed_at) AS study_date, SUM(xp_earned) AS total_xp
                FROM user_lesson_progress
                WHERE user_id = ?
                  AND completed_at IS NOT NULL
                  AND DATE(completed_at) BETWEEN ? AND ?
                GROUP BY DATE(completed_at)
                """,
                rs -> {
                    java.sql.Date sqlDate = rs.getDate("study_date");
                    if (sqlDate != null) {
                        xpByDate.put(sqlDate.toLocalDate(), rs.getInt("total_xp"));
                    }
                },
                userId,
                monday,
                sunday
        );

        List<WeeklyActivityDayDto> week = new ArrayList<>(7);
        for (int i = 0; i < 7; i++) {
            LocalDate cursor = monday.plusDays(i);
            String label = cursor.getDayOfWeek().getDisplayName(TextStyle.SHORT, Locale.ENGLISH);
            week.add(new WeeklyActivityDayDto(
                    cursor.toString(),
                    label,
                    xpByDate.getOrDefault(cursor, 0),
                    cursor.equals(today)
            ));
        }
        return week;
    }

    @Transactional(readOnly = true)
    public List<AchievementDto> getAchievements(String userId) {
        GamificationStatsDto stats = getStats(userId);
        Integer writingCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM writing_attempts WHERE user_id = ?",
                Integer.class,
                userId
        );
        Integer speakingCount = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM speaking_attempts WHERE user_id = ?",
                Integer.class,
                userId
        );
        int writingTotal = writingCount == null ? 0 : writingCount;
        int speakingTotal = speakingCount == null ? 0 : speakingCount;

        return jdbcTemplate.query(
                "SELECT id, title, description, icon, target, xp_bonus, category FROM achievements",
                (rs, rowNum) -> {
                    String category = rs.getString("category");
                    int target = rs.getInt("target");
                    int progress = switch (category) {
                        case "lesson" -> stats.lessonsCompleted();
                        case "streak" -> stats.currentStreak();
                        case "xp" -> stats.totalXp();
                        case "writing" -> writingTotal;
                        case "speaking" -> speakingTotal;
                        default -> 0;
                    };
                    return new AchievementDto(
                            rs.getString("id"),
                            rs.getString("title"),
                            rs.getString("description"),
                            rs.getString("icon"),
                            Math.min(progress, target),
                            target,
                            progress >= target,
                            rs.getInt("xp_bonus"),
                            category
                    );
                }
        );
    }

    @Transactional
    public GamificationStatsDto recordVocabularyReview(String userId, String phraseId) {
        Integer existing = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM vocabulary_progress WHERE user_id = ? AND phrase_id = ?",
                Integer.class,
                userId,
                phraseId
        );
        boolean isNew = existing == null || existing == 0;

        jdbcTemplate.update(
                """
                INSERT INTO vocabulary_progress (user_id, phrase_id, mastery_level, review_count, last_reviewed_at)
                VALUES (?, ?, 1, 1, ?)
                ON DUPLICATE KEY UPDATE
                    mastery_level = LEAST(5, mastery_level + 1),
                    review_count = review_count + 1,
                    last_reviewed_at = VALUES(last_reviewed_at)
                """,
                userId,
                phraseId,
                Instant.now()
        );

        UserStatsEntity stats = userStatsRepository.findById(userId).orElseGet(() -> {
            UserStatsEntity created = new UserStatsEntity();
            created.setUserId(userId);
            return created;
        });
        LocalDate today = LocalDate.now();
        int xp = 2;
        if (stats.getLastStudyDate() == null || !stats.getLastStudyDate().equals(today)) {
            stats.setCurrentStreak(
                    stats.getLastStudyDate() != null && stats.getLastStudyDate().equals(today.minusDays(1))
                            ? stats.getCurrentStreak() + 1
                            : 1
            );
            stats.setTodayXp(xp);
        } else {
            stats.setTodayXp(stats.getTodayXp() + xp);
        }
        stats.setBestStreak(Math.max(stats.getBestStreak(), stats.getCurrentStreak()));
        stats.setTotalXp(stats.getTotalXp() + xp);
        stats.setLastStudyDate(today);
        if (isNew) {
            stats.setWordsLearned(stats.getWordsLearned() + 1);
        }
        userStatsRepository.save(stats);
        return getStats(userId);
    }

    @Transactional
    public GamificationStatsDto recordWritingPractice(String userId, String kanaId, int strokeCount) {
        int xp = 5;
        jdbcTemplate.update(
                """
                INSERT INTO writing_attempts (id, user_id, kana_id, stroke_count, xp_awarded)
                VALUES (?, ?, ?, ?, ?)
                """,
                "wrt-" + java.util.UUID.randomUUID(),
                userId,
                kanaId,
                Math.max(1, strokeCount),
                xp
        );

        UserStatsEntity stats = userStatsRepository.findById(userId).orElseGet(() -> {
            UserStatsEntity created = new UserStatsEntity();
            created.setUserId(userId);
            return created;
        });
        LocalDate today = LocalDate.now();
        if (stats.getLastStudyDate() == null || !stats.getLastStudyDate().equals(today)) {
            stats.setCurrentStreak(
                    stats.getLastStudyDate() != null && stats.getLastStudyDate().equals(today.minusDays(1))
                            ? stats.getCurrentStreak() + 1
                            : 1
            );
            stats.setTodayXp(xp);
        } else {
            stats.setTodayXp(stats.getTodayXp() + xp);
        }
        stats.setBestStreak(Math.max(stats.getBestStreak(), stats.getCurrentStreak()));
        stats.setTotalXp(stats.getTotalXp() + xp);
        stats.setLastStudyDate(today);
        userStatsRepository.save(stats);
        return getStats(userId);
    }

    public DailyChallengeDto getDailyChallenge(String userId) {
        GamificationStatsDto stats = getStats(userId);
        int completed = Math.min(5, Math.max(0, stats.todayXp() / 8));
        return new DailyChallengeDto(
                "dc-today",
                "Morning Kana Warm-Up",
                "Review 5 flashcards and earn a bonus +25 XP today.",
                25,
                completed,
                5,
                "/vocabulary/flashcards"
        );
    }
}
