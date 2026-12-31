package com.nihongoquest.backend.speaking;

import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.security.AuthenticatedUser;
import com.nihongoquest.backend.speaking.SpeakingAssessmentService.AttemptSavedResponse;
import com.nihongoquest.backend.speaking.SpeakingAssessmentService.PronunciationAssessmentResponse;
import com.nihongoquest.backend.speaking.SpeakingAssessmentService.RecordAttemptRequest;

@RestController
@RequestMapping("/api/v1/speaking")
public class SpeakingController {
    private final SpeakingAssessmentService assessmentService;

    public SpeakingController(SpeakingAssessmentService assessmentService) {
        this.assessmentService = assessmentService;
    }

    @GetMapping("/status")
    public Map<String, Object> status() {
        return Map.of("groqConfigured", assessmentService.isGroqConfigured());
    }

    @PostMapping("/attempts")
    public AttemptSavedResponse recordAttempt(
            @RequestBody RecordAttemptRequest request,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        return assessmentService.recordPracticeAttempt(principal.userId(), request);
    }

    @PostMapping(value = "/assess", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public PronunciationAssessmentResponse assess(
            @RequestParam String promptId,
            @RequestParam String expectedJapanese,
            @RequestParam("audio") MultipartFile audio,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        if (principal == null) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "UNAUTHORIZED", "Authentication required.");
        }
        return assessmentService.assessRecording(principal.userId(), promptId, expectedJapanese, audio);
    }
}
