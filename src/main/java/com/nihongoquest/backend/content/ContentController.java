package com.nihongoquest.backend.content;

import java.util.List;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.nihongoquest.backend.content.ContentDtos.CourseDto;
import com.nihongoquest.backend.content.ContentDtos.CourseOverviewDto;
import com.nihongoquest.backend.content.ContentDtos.GrammarPointDto;
import com.nihongoquest.backend.content.ContentDtos.KanaDto;
import com.nihongoquest.backend.content.ContentDtos.KanjiDto;
import com.nihongoquest.backend.content.ContentDtos.LessonDto;
import com.nihongoquest.backend.content.ContentDtos.PhraseDto;
import com.nihongoquest.backend.content.ContentDtos.ReadingPassageDto;
import com.nihongoquest.backend.content.ContentDtos.SpeakingPromptDto;
import com.nihongoquest.backend.security.AuthenticatedUser;

@RestController
@RequestMapping("/api/v1")
public class ContentController {
    private final ContentService contentService;

    public ContentController(ContentService contentService) {
        this.contentService = contentService;
    }

    @GetMapping("/courses")
    public List<CourseOverviewDto> getCoursesOverview(@AuthenticationPrincipal AuthenticatedUser principal) {
        return contentService.getCoursesOverview(principal == null ? null : principal.userId());
    }

    @GetMapping("/courses/active")
    public CourseDto getActiveCourse(@AuthenticationPrincipal AuthenticatedUser principal) {
        return contentService.getActiveCourse(principal == null ? null : principal.userId());
    }

    @GetMapping("/courses/{level}")
    public CourseDto getCourseByLevel(
            @PathVariable String level,
            @AuthenticationPrincipal AuthenticatedUser principal
    ) {
        return contentService.getCourseByLevel(level, principal == null ? null : principal.userId());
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
    public List<PhraseDto> getVocabularyDeck(@RequestParam(required = false) String level) {
        return contentService.getVocabularyDeck(level);
    }

    @GetMapping("/kana")
    public List<KanaDto> getKanaCharacters() {
        return contentService.getKanaCharacters();
    }

    @GetMapping("/kanji")
    public List<KanjiDto> getKanjiCharacters(@RequestParam(required = false) String level) {
        return contentService.getKanjiCharacters(level);
    }

    @GetMapping("/grammar")
    public List<GrammarPointDto> getGrammarPoints(@RequestParam(required = false) String level) {
        return contentService.getGrammarPoints(level);
    }

    @GetMapping("/speaking/prompts")
    public List<SpeakingPromptDto> getSpeakingPrompts(@RequestParam(required = false) String level) {
        return contentService.getSpeakingPrompts(level);
    }

    @GetMapping("/reading")
    public List<ReadingPassageDto> getReadingPassages(@RequestParam(required = false) String level) {
        return contentService.getReadingPassages(level);
    }
}
