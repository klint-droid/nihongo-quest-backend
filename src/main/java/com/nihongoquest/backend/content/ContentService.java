package com.nihongoquest.backend.content;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.content.ContentDtos.CourseDto;
import com.nihongoquest.backend.content.ContentDtos.CourseOverviewDto;
import com.nihongoquest.backend.content.ContentDtos.ExerciseDto;
import com.nihongoquest.backend.content.ContentDtos.ExerciseOptionDto;
import com.nihongoquest.backend.content.ContentDtos.GrammarExampleDto;
import com.nihongoquest.backend.content.ContentDtos.GrammarPointDto;
import com.nihongoquest.backend.content.ContentDtos.KanaDto;
import com.nihongoquest.backend.content.ContentDtos.KanjiDto;
import com.nihongoquest.backend.content.ContentDtos.LessonDto;
import com.nihongoquest.backend.content.ContentDtos.PhraseDto;
import com.nihongoquest.backend.content.ContentDtos.PronunciationChunkDto;
import com.nihongoquest.backend.content.ContentDtos.ReadingPassageDto;
import com.nihongoquest.backend.content.ContentDtos.ReadingQuestionDto;
import com.nihongoquest.backend.content.ContentDtos.ReadingVocabDto;
import com.nihongoquest.backend.content.ContentDtos.SpeakingPromptDto;
import com.nihongoquest.backend.content.ContentDtos.UnitDto;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

@Service
public class ContentService {
    private final JdbcTemplate jdbcTemplate;
    private final ObjectMapper objectMapper;

    public ContentService(JdbcTemplate jdbcTemplate, ObjectMapper objectMapper) {
        this.jdbcTemplate = jdbcTemplate;
        this.objectMapper = objectMapper;
    }

    public CourseDto getActiveCourse(String userId) {
        List<Map<String, Object>> rows = jdbcTemplate.queryForList(
                "SELECT id, title, subtitle, jlpt_level FROM courses WHERE is_active = 1 LIMIT 1"
        );
        if (rows.isEmpty()) {
            throw new ApiException(HttpStatus.NOT_FOUND, "COURSE_NOT_FOUND", "No active course found.");
        }
        return buildCourseDto(rows.get(0), userId);
    }

    public List<CourseOverviewDto> getCoursesOverview(String userId) {
        Map<String, String> progressStatuses = loadUserLessonStatuses(userId);
        List<Map<String, Object>> rows = jdbcTemplate.queryForList(
                """
                SELECT id, title, subtitle, jlpt_level, is_active
                FROM courses
                ORDER BY FIELD(jlpt_level, 'N5', 'N4', 'N3', 'N2', 'N1')
                """
        );
        return rows.stream().map(row -> {
            String courseId = String.valueOf(row.get("id"));
            Integer totalUnits = jdbcTemplate.queryForObject(
                    "SELECT COUNT(*) FROM learning_units WHERE course_id = ?",
                    Integer.class,
                    courseId
            );
            List<String> lessonIds = jdbcTemplate.queryForList(
                    """
                    SELECT l.id
                    FROM lessons l
                    JOIN learning_units u ON u.id = l.unit_id
                    WHERE u.course_id = ?
                    """,
                    String.class,
                    courseId
            );
            int completed = 0;
            for (String lessonId : lessonIds) {
                if ("completed".equals(progressStatuses.get(lessonId))) {
                    completed += 1;
                }
            }
            Object activeRaw = row.get("is_active");
            boolean isActive = Boolean.TRUE.equals(activeRaw) || "1".equals(String.valueOf(activeRaw));
            return new CourseOverviewDto(
                    courseId,
                    String.valueOf(row.get("title")),
                    String.valueOf(row.get("subtitle")),
                    String.valueOf(row.get("jlpt_level")),
                    isActive,
                    totalUnits == null ? 0 : totalUnits,
                    lessonIds.size(),
                    completed
            );
        }).toList();
    }

    public CourseDto getCourseByLevel(String level, String userId) {
        String normalized = normalizeLevel(level);
        if (normalized == null) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "INVALID_JLPT_LEVEL", "JLPT level must be N5, N4, N3, N2, or N1.");
        }
        List<Map<String, Object>> rows = jdbcTemplate.queryForList(
                "SELECT id, title, subtitle, jlpt_level FROM courses WHERE jlpt_level = ? LIMIT 1",
                normalized
        );
        if (rows.isEmpty()) {
            throw new ApiException(HttpStatus.NOT_FOUND, "COURSE_NOT_FOUND", "Course not found for level " + normalized + ".");
        }
        return buildCourseDto(rows.get(0), userId);
    }

    private CourseDto buildCourseDto(Map<String, Object> course, String userId) {
        String courseId = String.valueOf(course.get("id"));
        Map<String, String> progressStatuses = loadUserLessonStatuses(userId);

        List<UnitDto> units = jdbcTemplate.query(
                "SELECT id, order_index, title, japanese_title, description, accent_color FROM learning_units WHERE course_id = ? ORDER BY order_index ASC",
                (rs, rowNum) -> {
                    String unitId = rs.getString("id");
                    List<LessonDto> lessons = loadLessonsForUnit(unitId, progressStatuses);
                    return new UnitDto(
                            unitId,
                            rs.getInt("order_index"),
                            rs.getString("title"),
                            rs.getString("japanese_title"),
                            rs.getString("description"),
                            rs.getString("accent_color"),
                            lessons
                    );
                },
                courseId
        );

        return new CourseDto(
                courseId,
                String.valueOf(course.get("title")),
                String.valueOf(course.get("subtitle")),
                String.valueOf(course.get("jlpt_level")),
                units
        );
    }

    private String normalizeLevel(String level) {
        if (level == null || level.isBlank()) {
            return null;
        }
        String upper = level.trim().toUpperCase(java.util.Locale.ROOT);
        return switch (upper) {
            case "N5", "N4", "N3", "N2", "N1" -> upper;
            default -> null;
        };
    }

    public List<LessonDto> getRecommendedLessons(String userId) {
        Map<String, String> progressStatuses = loadUserLessonStatuses(userId);
        return jdbcTemplate.query(
                """
                SELECT l.id, l.unit_id, l.title, l.subtitle, l.japanese_preview, l.lesson_type,
                       l.estimated_minutes, l.xp_reward, l.order_index, l.default_status
                FROM lessons l
                JOIN learning_units u ON u.id = l.unit_id
                WHERE l.default_status <> 'locked'
                ORDER BY u.order_index ASC, l.order_index ASC
                LIMIT 3
                """,
                (rs, rowNum) -> mapLesson(rs.getString("id"), rs.getString("unit_id"), rs.getString("title"),
                        rs.getString("subtitle"), rs.getString("japanese_preview"), rs.getString("lesson_type"),
                        rs.getInt("estimated_minutes"), rs.getInt("xp_reward"), rs.getInt("order_index"),
                        progressStatuses.getOrDefault(rs.getString("id"), rs.getString("default_status")))
        );
    }

    public LessonDto getLessonById(String lessonId, String userId) {
        Map<String, String> progressStatuses = loadUserLessonStatuses(userId);
        List<LessonDto> found = jdbcTemplate.query(
                """
                SELECT id, unit_id, title, subtitle, japanese_preview, lesson_type,
                       estimated_minutes, xp_reward, order_index, default_status
                FROM lessons WHERE id = ?
                """,
                (rs, rowNum) -> mapLesson(rs.getString("id"), rs.getString("unit_id"), rs.getString("title"),
                        rs.getString("subtitle"), rs.getString("japanese_preview"), rs.getString("lesson_type"),
                        rs.getInt("estimated_minutes"), rs.getInt("xp_reward"), rs.getInt("order_index"),
                        progressStatuses.getOrDefault(rs.getString("id"), rs.getString("default_status"))),
                lessonId
        );
        if (found.isEmpty()) {
            throw new ApiException(HttpStatus.NOT_FOUND, "LESSON_NOT_FOUND", "Lesson not found.");
        }
        return found.get(0);
    }

    public List<PhraseDto> getVocabularyDeck(String level) {
        String normalized = normalizeLevel(level);
        if (normalized != null) {
            return jdbcTemplate.query(
                    """
                    SELECT id, japanese, furigana, romaji, english, category,
                           example_sentence, example_translation, notes
                    FROM phrases
                    WHERE jlpt_level = ?
                    ORDER BY id ASC
                    """,
                    (rs, rowNum) -> new PhraseDto(
                            rs.getString("id"),
                            rs.getString("japanese"),
                            rs.getString("furigana"),
                            rs.getString("romaji"),
                            rs.getString("english"),
                            rs.getString("category"),
                            rs.getString("example_sentence"),
                            rs.getString("example_translation"),
                            rs.getString("notes")
                    ),
                    normalized
            );
        }
        return jdbcTemplate.query(
                """
                SELECT id, japanese, furigana, romaji, english, category,
                       example_sentence, example_translation, notes
                FROM phrases
                ORDER BY id ASC
                """,
                (rs, rowNum) -> new PhraseDto(
                        rs.getString("id"),
                        rs.getString("japanese"),
                        rs.getString("furigana"),
                        rs.getString("romaji"),
                        rs.getString("english"),
                        rs.getString("category"),
                        rs.getString("example_sentence"),
                        rs.getString("example_translation"),
                        rs.getString("notes")
                )
        );
    }

    public List<KanaDto> getKanaCharacters() {
        return jdbcTemplate.query(
                """
                SELECT id, `character`, romaji, script, stroke_count, mnemonic,
                       example_word, example_reading, example_meaning
                FROM kana_characters
                """,
                (rs, rowNum) -> new KanaDto(
                        rs.getString("id"),
                        rs.getString("character"),
                        rs.getString("romaji"),
                        rs.getString("script"),
                        rs.getInt("stroke_count"),
                        rs.getString("mnemonic"),
                        rs.getString("example_word"),
                        rs.getString("example_reading"),
                        rs.getString("example_meaning")
                )
        );
    }

    public List<KanjiDto> getKanjiCharacters(String level) {
        String normalized = normalizeLevel(level);
        if (normalized != null) {
            return jdbcTemplate.query(
                    """
                    SELECT id, `character`, onyomi, kunyomi, meaning, stroke_count, jlpt_level,
                           example_word, example_reading, example_meaning
                    FROM kanji_characters
                    WHERE jlpt_level = ?
                    ORDER BY stroke_count ASC, id ASC
                    """,
                    (rs, rowNum) -> new KanjiDto(
                            rs.getString("id"),
                            rs.getString("character"),
                            rs.getString("onyomi"),
                            rs.getString("kunyomi"),
                            rs.getString("meaning"),
                            rs.getInt("stroke_count"),
                            rs.getString("jlpt_level"),
                            rs.getString("example_word"),
                            rs.getString("example_reading"),
                            rs.getString("example_meaning")
                    ),
                    normalized
            );
        }
        return jdbcTemplate.query(
                """
                SELECT id, `character`, onyomi, kunyomi, meaning, stroke_count, jlpt_level,
                       example_word, example_reading, example_meaning
                FROM kanji_characters
                ORDER BY FIELD(jlpt_level, 'N5', 'N4', 'N3', 'N2', 'N1'), stroke_count ASC, id ASC
                """,
                (rs, rowNum) -> new KanjiDto(
                        rs.getString("id"),
                        rs.getString("character"),
                        rs.getString("onyomi"),
                        rs.getString("kunyomi"),
                        rs.getString("meaning"),
                        rs.getInt("stroke_count"),
                        rs.getString("jlpt_level"),
                        rs.getString("example_word"),
                        rs.getString("example_reading"),
                        rs.getString("example_meaning")
                )
        );
    }

    public List<GrammarPointDto> getGrammarPoints(String level) {
        String normalized = normalizeLevel(level);
        if (normalized != null) {
            return jdbcTemplate.query(
                    "SELECT id, pattern, title, level, summary, explanation, examples_json FROM grammar_points WHERE level = ?",
                    (rs, rowNum) -> new GrammarPointDto(
                            rs.getString("id"),
                            rs.getString("pattern"),
                            rs.getString("title"),
                            rs.getString("level"),
                            rs.getString("summary"),
                            rs.getString("explanation"),
                            readJson(rs.getString("examples_json"), new TypeReference<List<GrammarExampleDto>>() {})
                    ),
                    normalized
            );
        }
        return jdbcTemplate.query(
                "SELECT id, pattern, title, level, summary, explanation, examples_json FROM grammar_points",
                (rs, rowNum) -> new GrammarPointDto(
                        rs.getString("id"),
                        rs.getString("pattern"),
                        rs.getString("title"),
                        rs.getString("level"),
                        rs.getString("summary"),
                        rs.getString("explanation"),
                        readJson(rs.getString("examples_json"), new TypeReference<List<GrammarExampleDto>>() {})
                )
        );
    }

    public List<SpeakingPromptDto> getSpeakingPrompts(String level) {
        String normalized = normalizeLevel(level);
        if (normalized != null) {
            return jdbcTemplate.query(
                    """
                    SELECT id, title, japanese, romaji, english, difficulty, tip, category,
                           target_duration_ms, reference_wave_json, chunks_json
                    FROM speaking_prompts
                    WHERE jlpt_level = ?
                    """,
                    (rs, rowNum) -> new SpeakingPromptDto(
                            rs.getString("id"),
                            rs.getString("title"),
                            rs.getString("japanese"),
                            rs.getString("romaji"),
                            rs.getString("english"),
                            rs.getString("difficulty"),
                            rs.getString("tip"),
                            rs.getString("category"),
                            rs.getInt("target_duration_ms"),
                            readJson(rs.getString("reference_wave_json"), new TypeReference<List<Double>>() {}),
                            readJson(rs.getString("chunks_json"), new TypeReference<List<PronunciationChunkDto>>() {})
                    ),
                    normalized
            );
        }
        return jdbcTemplate.query(
                """
                SELECT id, title, japanese, romaji, english, difficulty, tip, category,
                       target_duration_ms, reference_wave_json, chunks_json
                FROM speaking_prompts
                """,
                (rs, rowNum) -> new SpeakingPromptDto(
                        rs.getString("id"),
                        rs.getString("title"),
                        rs.getString("japanese"),
                        rs.getString("romaji"),
                        rs.getString("english"),
                        rs.getString("difficulty"),
                        rs.getString("tip"),
                        rs.getString("category"),
                        rs.getInt("target_duration_ms"),
                        readJson(rs.getString("reference_wave_json"), new TypeReference<List<Double>>() {}),
                        readJson(rs.getString("chunks_json"), new TypeReference<List<PronunciationChunkDto>>() {})
                )
        );
    }

    public List<ReadingPassageDto> getReadingPassages(String level) {
        String normalized = normalizeLevel(level);
        if (normalized != null) {
            return jdbcTemplate.query(
                    """
                    SELECT id, title, japanese_title, jlpt_level, estimated_minutes,
                           body_japanese, body_kana, translation, key_vocab_json, questions_json
                    FROM reading_passages
                    WHERE jlpt_level = ?
                    ORDER BY id ASC
                    """,
                    (rs, rowNum) -> new ReadingPassageDto(
                            rs.getString("id"),
                            rs.getString("title"),
                            rs.getString("japanese_title"),
                            rs.getString("jlpt_level"),
                            rs.getInt("estimated_minutes"),
                            rs.getString("body_japanese"),
                            rs.getString("body_kana"),
                            rs.getString("translation"),
                            readJson(rs.getString("key_vocab_json"), new TypeReference<List<ReadingVocabDto>>() {}),
                            readJson(rs.getString("questions_json"), new TypeReference<List<ReadingQuestionDto>>() {})
                    ),
                    normalized
            );
        }
        return jdbcTemplate.query(
                """
                SELECT id, title, japanese_title, jlpt_level, estimated_minutes,
                       body_japanese, body_kana, translation, key_vocab_json, questions_json
                FROM reading_passages
                ORDER BY FIELD(jlpt_level, 'N5', 'N4', 'N3', 'N2', 'N1'), id ASC
                """,
                (rs, rowNum) -> new ReadingPassageDto(
                        rs.getString("id"),
                        rs.getString("title"),
                        rs.getString("japanese_title"),
                        rs.getString("jlpt_level"),
                        rs.getInt("estimated_minutes"),
                        rs.getString("body_japanese"),
                        rs.getString("body_kana"),
                        rs.getString("translation"),
                        readJson(rs.getString("key_vocab_json"), new TypeReference<List<ReadingVocabDto>>() {}),
                        readJson(rs.getString("questions_json"), new TypeReference<List<ReadingQuestionDto>>() {})
                )
        );
    }

    private List<LessonDto> loadLessonsForUnit(String unitId, Map<String, String> progressStatuses) {
        List<LessonDto> rawLessons = jdbcTemplate.query(
                """
                SELECT id, unit_id, title, subtitle, japanese_preview, lesson_type,
                       estimated_minutes, xp_reward, order_index, default_status
                FROM lessons WHERE unit_id = ? ORDER BY order_index ASC
                """,
                (rs, rowNum) -> mapLesson(rs.getString("id"), rs.getString("unit_id"), rs.getString("title"),
                        rs.getString("subtitle"), rs.getString("japanese_preview"), rs.getString("lesson_type"),
                        rs.getInt("estimated_minutes"), rs.getInt("xp_reward"), rs.getInt("order_index"),
                        progressStatuses.getOrDefault(rs.getString("id"), rs.getString("default_status"))),
                unitId
        );

        // Dynamically unlock the next lesson when the previous one is completed
        List<LessonDto> resolved = new java.util.ArrayList<>(rawLessons.size());
        boolean previousCompleted = false;
        for (LessonDto lesson : rawLessons) {
            String effectiveStatus = lesson.status();
            if ("locked".equals(effectiveStatus) && previousCompleted) {
                effectiveStatus = "available";
            }
            resolved.add(new LessonDto(
                    lesson.id(), lesson.unitId(), lesson.title(), lesson.subtitle(),
                    lesson.japanesePreview(), lesson.type(), lesson.estimatedMinutes(),
                    lesson.xpReward(), lesson.orderIndex(), effectiveStatus,
                    lesson.phrases(), lesson.exercises()
            ));
            previousCompleted = "completed".equals(effectiveStatus);
        }
        return resolved;
    }

    private LessonDto mapLesson(
            String id,
            String unitId,
            String title,
            String subtitle,
            String japanesePreview,
            String type,
            int estimatedMinutes,
            int xpReward,
            int orderIndex,
            String status
    ) {
        List<PhraseDto> phrases = jdbcTemplate.query(
                """
                SELECT id, japanese, furigana, romaji, english, category,
                       example_sentence, example_translation, notes
                FROM phrases WHERE lesson_id = ? ORDER BY id ASC
                """,
                (rs, rowNum) -> new PhraseDto(
                        rs.getString("id"),
                        rs.getString("japanese"),
                        rs.getString("furigana"),
                        rs.getString("romaji"),
                        rs.getString("english"),
                        rs.getString("category"),
                        rs.getString("example_sentence"),
                        rs.getString("example_translation"),
                        rs.getString("notes")
                ),
                id
        );

        List<ExerciseDto> exercises = jdbcTemplate.query(
                """
                SELECT id, lesson_id, kind, prompt, japanese_prompt, romaji_hint, audio_hint, explanation
                FROM exercises WHERE lesson_id = ? ORDER BY order_index ASC
                """,
                (rs, rowNum) -> {
                    String exerciseId = rs.getString("id");
                    List<ExerciseOptionDto> options = jdbcTemplate.query(
                            """
                            SELECT id, label, sublabel, is_correct
                            FROM exercise_options WHERE exercise_id = ? ORDER BY order_index ASC
                            """,
                            (optRs, optRow) -> new ExerciseOptionDto(
                                    optRs.getString("id"),
                                    optRs.getString("label"),
                                    optRs.getString("sublabel"),
                                    optRs.getBoolean("is_correct")
                            ),
                            exerciseId
                    );
                    return new ExerciseDto(
                            exerciseId,
                            rs.getString("lesson_id"),
                            rs.getString("kind"),
                            rs.getString("prompt"),
                            rs.getString("japanese_prompt"),
                            rs.getString("romaji_hint"),
                            rs.getString("audio_hint"),
                            options,
                            rs.getString("explanation")
                    );
                },
                id
        );

        return new LessonDto(id, unitId, title, subtitle, japanesePreview, type,
                estimatedMinutes, xpReward, orderIndex, status, phrases, exercises);
    }

    private Map<String, String> loadUserLessonStatuses(String userId) {
        Map<String, String> map = new HashMap<>();
        if (userId == null || userId.isBlank()) {
            return map;
        }
        jdbcTemplate.query(
                "SELECT lesson_id, status FROM user_lesson_progress WHERE user_id = ?",
                rs -> {
                    map.put(rs.getString("lesson_id"), rs.getString("status"));
                },
                userId
        );
        return map;
    }

    private <T> T readJson(String json, TypeReference<T> typeRef) {
        try {
            return objectMapper.readValue(json, typeRef);
        } catch (Exception ex) {
            throw new ApiException(HttpStatus.INTERNAL_SERVER_ERROR, "DATA_PARSE_ERROR", "Failed to parse content data.");
        }
    }
}
