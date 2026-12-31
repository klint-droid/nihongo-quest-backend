package com.nihongoquest.backend.content;

import java.util.List;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.nihongoquest.backend.content.ContentDtos.CourseDto;
import com.nihongoquest.backend.content.ContentDtos.GrammarPointDto;
import com.nihongoquest.backend.content.ContentDtos.KanaDto;
import com.nihongoquest.backend.content.ContentDtos.LessonDto;
import com.nihongoquest.backend.content.ContentDtos.PhraseDto;
import com.nihongoquest.backend.content.ContentDtos.SpeakingPromptDto;
import com.nihongoquest.backend.security.AuthenticatedUser;

@RestController
@RequestMapping("/api/v1")
public class ContentController {
    private final ContentService contentService;

    public ContentController(ContentService contentService) {
        this.contentService = contentService;
    }

    @GetMapping("/courses/active")
    public CourseDto getActiveCourse(@AuthenticationPrincipal AuthenticatedUser principal) {
        return contentService.getActiveCourse(principal == null ? null : principal.userId());
    }

    @GetMapping("/lessons/recommended")
    public List<LessonDto> getRecommendedLessons(@AuthenticationPrincipal AuthenticatedUser principal) {
        return contentService.getRecommendedLessons(principal == null ? null : principal.userId());
    }

    @GetMapping("/lessons/{id}")
    public LessonDto getLessonById(
            @PathVariable String id,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        return contentService.getLessonById(id, principal == null ? null : principal.userId());
    }

    @GetMapping("/vocabulary")
    public List<PhraseDto> getVocabularyDeck() {
        return contentService.getVocabularyDeck();
    }

    @GetMapping("/kana")
    public List<KanaDto> getKanaCharacters() {
        return contentService.getKanaCharacters();
    }

    @GetMapping("/grammar")
    public List<GrammarPointDto> getGrammarPoints() {
        return contentService.getGrammarPoints();
    }

    @GetMapping("/speaking/prompts")
    public List<SpeakingPromptDto> getSpeakingPrompts() {
        return contentService.getSpeakingPrompts();
    }
}
