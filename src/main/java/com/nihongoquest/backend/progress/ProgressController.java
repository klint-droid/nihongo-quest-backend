package com.nihongoquest.backend.progress;

import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.progress.ProgressService.AchievementDto;
import com.nihongoquest.backend.progress.ProgressService.CompleteLessonRequest;
import com.nihongoquest.backend.progress.ProgressService.DailyChallengeDto;
import com.nihongoquest.backend.progress.ProgressService.GamificationStatsDto;
import com.nihongoquest.backend.progress.ProgressService.SyncOperationRequest;
import com.nihongoquest.backend.progress.ProgressService.WeeklyActivityDayDto;
import com.nihongoquest.backend.security.AuthenticatedUser;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/v1")
public class ProgressController {
    private final ProgressService progressService;

    public ProgressController(ProgressService progressService) {
        this.progressService = progressService;
    }

    @GetMapping("/progress/stats")
    public GamificationStatsDto getStats(@AuthenticationPrincipal AuthenticatedUser principal) {
        return progressService.getStats(requireUserId(principal));
    }

    @GetMapping("/progress/weekly")
    public List<WeeklyActivityDayDto> getWeeklyActivity(@AuthenticationPrincipal AuthenticatedUser principal) {
        return progressService.getWeeklyActivity(requireUserId(principal));
    }

    @PostMapping("/lessons/{id}/complete")
    public GamificationStatsDto completeLesson(
            @PathVariable String id,
            @Valid @RequestBody CompleteLessonRequest request,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        return progressService.completeLesson(requireUserId(principal), id, request);
    }

    @GetMapping("/gamification/achievements")
    public List<AchievementDto> getAchievements(@AuthenticationPrincipal AuthenticatedUser principal) {
        return progressService.getAchievements(requireUserId(principal));
    }

    @GetMapping("/gamification/daily-challenge")
    public DailyChallengeDto getDailyChallenge(@AuthenticationPrincipal AuthenticatedUser principal) {
        return progressService.getDailyChallenge(requireUserId(principal));
    }

    @PostMapping("/vocabulary/{phraseId}/review")
    public GamificationStatsDto reviewVocabulary(
            @PathVariable String phraseId,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        return progressService.recordVocabularyReview(requireUserId(principal), phraseId);
    }

    public record WritingPracticeRequest(int strokeCount) {}

    @PostMapping("/writing/{kanaId}/complete")
    public GamificationStatsDto completeWriting(
            @PathVariable String kanaId,
            @RequestBody WritingPracticeRequest request,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        return progressService.recordWritingPractice(requireUserId(principal), kanaId, request.strokeCount());
    }

    @PostMapping("/sync/operations")
    public Map<String, Object> syncOperations(
            @Valid @RequestBody List<SyncOperationRequest> operations,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        String userId = requireUserId(principal);
        int processed = 0;
        for (SyncOperationRequest op : operations) {
            if ("lesson_completed".equals(op.type()) && op.payload() != null) {
                Object lessonId = op.payload().get("lessonId");
                Object accuracy = op.payload().get("accuracyPercent");
                Object xp = op.payload().get("xpEarned");
                if (lessonId instanceof String id) {
                    int accVal = accuracy instanceof Number n ? n.intValue() : 100;
                    int xpVal = xp instanceof Number n ? n.intValue() : 15;
                    progressService.completeLesson(userId, id, new CompleteLessonRequest(accVal, xpVal));
                    processed++;
                }
            }
        }
        return Map.of("accepted", processed);
    }

    private String requireUserId(AuthenticatedUser principal) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        return principal.userId();
    }
}
