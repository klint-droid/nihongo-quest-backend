package com.nihongoquest.backend.content;

import java.util.List;

public final class ContentDtos {
    private ContentDtos() {}

    public record PhraseDto(
            String id,
            String japanese,
            String furigana,
            String romaji,
            String english,
            String category,
            String exampleSentence,
            String exampleTranslation,
            String notes
    ) {}

    public record ExerciseOptionDto(
            String id,
            String label,
            String sublabel,
            boolean isCorrect
    ) {}

    public record ExerciseDto(
            String id,
            String lessonId,
            String kind,
            String prompt,
            String japanesePrompt,
            String romajiHint,
            String audioHint,
            List<ExerciseOptionDto> options,
            String explanation
    ) {}

    public record LessonDto(
            String id,
            String unitId,
            String title,
            String subtitle,
            String japanesePreview,
            String type,
            int estimatedMinutes,
            int xpReward,
            int orderIndex,
            String status,
            List<PhraseDto> phrases,
            List<ExerciseDto> exercises
    ) {}

    public record UnitDto(
            String id,
            int orderIndex,
            String title,
            String japaneseTitle,
            String description,
            String accentColor,
            List<LessonDto> lessons
    ) {}

    public record CourseDto(
            String id,
            String title,
            String subtitle,
            String jlptLevel,
            List<UnitDto> units
    ) {}

    public record CourseOverviewDto(
            String id,
            String title,
            String subtitle,
            String jlptLevel,
            boolean isActive,
            int totalUnits,
            int totalLessons,
            int completedLessons
    ) {}

    public record KanaDto(
            String id,
            String character,
            String romaji,
            String script,
            int strokeCount,
            String mnemonic,
            String exampleWord,
            String exampleReading,
            String exampleMeaning
    ) {}

    public record KanjiDto(
            String id,
            String character,
            String onyomi,
            String kunyomi,
            String meaning,
            int strokeCount,
            String jlptLevel,
            String exampleWord,
            String exampleReading,
            String exampleMeaning
    ) {}

    public record GrammarExampleDto(
            String japanese,
            String romaji,
            String english
    ) {}

    public record GrammarPointDto(
            String id,
            String pattern,
            String title,
            String level,
            String summary,
            String explanation,
            List<GrammarExampleDto> examples
    ) {}

    public record PronunciationChunkDto(
            String text,
            String romaji,
            String meaning
    ) {}

    public record SpeakingPromptDto(
            String id,
            String title,
            String japanese,
            String romaji,
            String english,
            String difficulty,
            String tip,
            String category,
            int targetDurationMs,
            List<Double> referenceWave,
            List<PronunciationChunkDto> chunks
    ) {}

    public record ReadingVocabDto(
            String word,
            String reading,
            String meaning
    ) {}

    public record ReadingQuestionDto(
            String prompt,
            List<String> options,
            int correctIndex,
            String explanation
    ) {}

    public record ReadingPassageDto(
            String id,
            String title,
            String japaneseTitle,
            String jlptLevel,
            int estimatedMinutes,
            String bodyJapanese,
            String bodyKana,
            String translation,
            List<ReadingVocabDto> keyVocab,
            List<ReadingQuestionDto> questions
    ) {}
}
