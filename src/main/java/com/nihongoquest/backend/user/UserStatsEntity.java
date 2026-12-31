package com.nihongoquest.backend.user;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "user_stats")
public class UserStatsEntity {

    @Id
    @Column(name = "user_id")
    private String userId;

    @Column(name = "total_xp", nullable = false)
    private int totalXp;

    @Column(name = "today_xp", nullable = false)
    private int todayXp;

    @Column(name = "current_streak", nullable = false)
    private int currentStreak;

    @Column(name = "best_streak", nullable = false)
    private int bestStreak;

    @Column(nullable = false)
    private int hearts = 5;

    @Column(name = "max_hearts", nullable = false)
    private int maxHearts = 5;

    @Column(name = "lessons_completed", nullable = false)
    private int lessonsCompleted;

    @Column(name = "words_learned", nullable = false)
    private int wordsLearned;

    @Column(name = "last_study_date")
    private LocalDate lastStudyDate;

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public int getTotalXp() { return totalXp; }
    public void setTotalXp(int totalXp) { this.totalXp = totalXp; }

    public int getTodayXp() { return todayXp; }
    public void setTodayXp(int todayXp) { this.todayXp = todayXp; }

    public int getCurrentStreak() { return currentStreak; }
    public void setCurrentStreak(int currentStreak) { this.currentStreak = currentStreak; }

    public int getBestStreak() { return bestStreak; }
    public void setBestStreak(int bestStreak) { this.bestStreak = bestStreak; }

    public int getHearts() { return hearts; }
    public void setHearts(int hearts) { this.hearts = hearts; }

    public int getMaxHearts() { return maxHearts; }
    public void setMaxHearts(int maxHearts) { this.maxHearts = maxHearts; }

    public int getLessonsCompleted() { return lessonsCompleted; }
    public void setLessonsCompleted(int lessonsCompleted) { this.lessonsCompleted = lessonsCompleted; }

    public int getWordsLearned() { return wordsLearned; }
    public void setWordsLearned(int wordsLearned) { this.wordsLearned = wordsLearned; }

    public LocalDate getLastStudyDate() { return lastStudyDate; }
    public void setLastStudyDate(LocalDate lastStudyDate) { this.lastStudyDate = lastStudyDate; }
}
