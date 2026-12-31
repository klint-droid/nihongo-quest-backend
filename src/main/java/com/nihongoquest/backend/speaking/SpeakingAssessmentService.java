package com.nihongoquest.backend.speaking;

import java.io.ByteArrayOutputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.nihongoquest.backend.common.ApiException;
import com.nihongoquest.backend.user.UserStatsEntity;
import com.nihongoquest.backend.user.UserStatsRepository;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

@Service
public class SpeakingAssessmentService {
    private static final String GROQ_TRANSCRIBE_URL = "https://api.groq.com/openai/v1/audio/transcriptions";

    private final JdbcTemplate jdbcTemplate;
    private final UserStatsRepository userStatsRepository;
    private final ObjectMapper objectMapper;
    private final String groqApiKey;
    private final String whisperModel;
    private final HttpClient httpClient = HttpClient.newHttpClient();

    public SpeakingAssessmentService(
            JdbcTemplate jdbcTemplate,
            UserStatsRepository userStatsRepository,
            ObjectMapper objectMapper,
            @Value("${app.groq.api-key:}") String groqApiKey,
            @Value("${app.groq.whisper-model:whisper-large-v3-turbo}") String whisperModel
    ) {
        this.jdbcTemplate = jdbcTemplate;
        this.userStatsRepository = userStatsRepository;
        this.objectMapper = objectMapper;
        this.groqApiKey = groqApiKey == null ? "" : groqApiKey.trim();
        this.whisperModel = whisperModel == null || whisperModel.isBlank() ? "whisper-large-v3-turbo" : whisperModel.trim();
    }

    public record ChunkScoreDto(String text, String status, int score) {}

    public record PronunciationAssessmentResponse(
            int overallScore,
            int accuracyScore,
            int fluencyScore,
            int xpAwarded,
            String heardText,
            List<ChunkScoreDto> chunks
    ) {}

    public record RecordAttemptRequest(String promptId, Integer pacingScore) {}

    public record AttemptSavedResponse(int attemptsCount, int xpAwarded, int totalXp) {}

    public boolean isGroqConfigured() {
        return !groqApiKey.isBlank();
    }

    @Transactional
    public AttemptSavedResponse recordPracticeAttempt(String userId, RecordAttemptRequest request) {
        int xp = 5;
        jdbcTemplate.update(
                """
                INSERT INTO speaking_attempts (id, user_id, prompt_id, overall_score, xp_awarded)
                VALUES (?, ?, ?, ?, ?)
                """,
                "spk-" + UUID.randomUUID(),
                userId,
                request.promptId(),
                request.pacingScore(),
                xp
        );
        int totalXp = awardXpAndStreak(userId, xp);
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM speaking_attempts WHERE user_id = ?",
                Integer.class,
                userId
        );
        return new AttemptSavedResponse(count == null ? 1 : count, xp, totalXp);
    }

    @Transactional
    public PronunciationAssessmentResponse assessRecording(
            String userId,
            String promptId,
            String expectedJapanese,
            MultipartFile audioFile
    ) {
        if (!isGroqConfigured()) {
            throw new ApiException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "SPEECH_ASSESSMENT_NOT_CONFIGURED",
                    "Groq Whisper is not configured yet. Add GROQ_API_KEY to backend/.env and restart Spring Boot."
            );
        }

        if (audioFile == null || audioFile.isEmpty()) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "EMPTY_AUDIO", "No audio recording was uploaded.");
        }

        try {
            String heardText = transcribeWithGroq(audioFile);
            String normExpected = normalizeJapanese(expectedJapanese);
            String normHeard = normalizeJapanese(heardText);

            int overall = computeSimilarityPercent(normExpected, normHeard);
            List<ChunkScoreDto> chunks = evaluateChunks(promptId, normHeard);

            // Derive fluency from length ratio alongside overall similarity
            double lenRatio = normExpected.isEmpty()
                    ? 0
                    : Math.min(normHeard.length(), normExpected.length()) / (double) Math.max(1, Math.max(normHeard.length(), normExpected.length()));
            int fluency = (int) Math.round(Math.min(100, (overall * 0.65) + (lenRatio * 100 * 0.35)));

            int xp = 10;
            jdbcTemplate.update(
                    """
                    INSERT INTO speaking_attempts (id, user_id, prompt_id, overall_score, accuracy_score, fluency_score, xp_awarded)
                    VALUES (?, ?, ?, ?, ?, ?, ?)
                    """,
                    "spk-" + UUID.randomUUID(),
                    userId,
                    promptId,
                    overall,
                    overall,
                    fluency,
                    xp
            );
            awardXpAndStreak(userId, xp);

            return new PronunciationAssessmentResponse(overall, overall, fluency, xp, heardText, chunks);
        } catch (ApiException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new ApiException(HttpStatus.BAD_GATEWAY, "SPEECH_ASSESSMENT_FAILED", "Could not transcribe audio with Groq Whisper.");
        }
    }

    private String transcribeWithGroq(MultipartFile audioFile) throws Exception {
        String boundary = "----NihongoQuestBoundary" + UUID.randomUUID().toString().replace("-", "");
        String filename = audioFile.getOriginalFilename();
        if (filename == null || filename.isBlank()) {
            filename = "recording.m4a";
        }
        String contentType = audioFile.getContentType();
        if (contentType == null || contentType.isBlank()) {
            contentType = "audio/m4a";
        }

        ByteArrayOutputStream out = new ByteArrayOutputStream();
        writeFormField(out, boundary, "model", whisperModel);
        writeFormField(out, boundary, "language", "ja");
        writeFormField(out, boundary, "response_format", "json");

        out.write(("--" + boundary + "\r\n").getBytes(StandardCharsets.UTF_8));
        out.write(("Content-Disposition: form-data; name=\"file\"; filename=\"" + filename + "\"\r\n").getBytes(StandardCharsets.UTF_8));
        out.write(("Content-Type: " + contentType + "\r\n\r\n").getBytes(StandardCharsets.UTF_8));
        out.write(audioFile.getBytes());
        out.write("\r\n".getBytes(StandardCharsets.UTF_8));
        out.write(("--" + boundary + "--\r\n").getBytes(StandardCharsets.UTF_8));

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(GROQ_TRANSCRIBE_URL))
                .header("Authorization", "Bearer " + groqApiKey)
                .header("Content-Type", "multipart/form-data; boundary=" + boundary)
                .header("Accept", "application/json")
                .POST(HttpRequest.BodyPublishers.ofByteArray(out.toByteArray()))
                .build();

        HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
        if (response.statusCode() != 200) {
            throw new ApiException(
                    HttpStatus.BAD_GATEWAY,
                    "GROQ_PROVIDER_ERROR",
                    "Groq Whisper returned HTTP " + response.statusCode() + ". Check GROQ_API_KEY and try again."
            );
        }

        Map<String, Object> body = objectMapper.readValue(response.body(), new TypeReference<Map<String, Object>>() {});
        Object text = body.get("text");
        return text == null ? "" : String.valueOf(text).trim();
    }

    private void writeFormField(ByteArrayOutputStream out, String boundary, String name, String value) throws Exception {
        out.write(("--" + boundary + "\r\n").getBytes(StandardCharsets.UTF_8));
        out.write(("Content-Disposition: form-data; name=\"" + name + "\"\r\n\r\n").getBytes(StandardCharsets.UTF_8));
        out.write(value.getBytes(StandardCharsets.UTF_8));
        out.write("\r\n".getBytes(StandardCharsets.UTF_8));
    }

    private List<ChunkScoreDto> evaluateChunks(String promptId, String normHeard) {
        List<ChunkScoreDto> result = new ArrayList<>();
        List<String> rows = jdbcTemplate.query(
                "SELECT chunks_json FROM speaking_prompts WHERE id = ?",
                (rs, rowNum) -> rs.getString("chunks_json"),
                promptId
        );
        if (rows.isEmpty()) {
            return result;
        }
        try {
            List<Map<String, Object>> chunks = objectMapper.readValue(rows.get(0), new TypeReference<List<Map<String, Object>>>() {});
            for (Map<String, Object> chunk : chunks) {
                String text = String.valueOf(chunk.getOrDefault("text", ""));
                String normChunk = normalizeJapanese(text);
                int score;
                if (!normChunk.isEmpty() && normHeard.contains(normChunk)) {
                    score = 100;
                } else {
                    score = bestWindowSimilarity(normChunk, normHeard);
                }
                String status = score >= 80 ? "matched" : score >= 45 ? "close" : "missed";
                result.add(new ChunkScoreDto(text, status, score));
            }
        } catch (Exception ignored) {
            // Leave chunks empty if JSON parse fails
        }
        return result;
    }

    private String normalizeJapanese(String input) {
        if (input == null) {
            return "";
        }
        return input
                .replaceAll("[\\s\\u3000、。！？!?.,・ー～〜「」『』()（）]", "")
                .trim();
    }

    private int bestWindowSimilarity(String target, String heard) {
        if (target.isEmpty() || heard.isEmpty()) {
            return 0;
        }
        int tLen = target.length();
        if (heard.length() <= tLen) {
            return computeSimilarityPercent(target, heard);
        }
        int best = 0;
        for (int i = 0; i <= heard.length() - tLen; i++) {
            String slice = heard.substring(i, i + tLen);
            int score = computeSimilarityPercent(target, slice);
            if (score > best) {
                best = score;
            }
        }
        return best;
    }

    private int computeSimilarityPercent(String a, String b) {
        if (a.isEmpty() && b.isEmpty()) {
            return 100;
        }
        int maxLen = Math.max(a.length(), b.length());
        if (maxLen == 0) {
            return 0;
        }
        int dist = levenshtein(a, b);
        return (int) Math.round(Math.max(0, (1.0 - ((double) dist / maxLen)) * 100.0));
    }

    private int levenshtein(String a, String b) {
        int[] prev = new int[b.length() + 1];
        int[] curr = new int[b.length() + 1];
        for (int j = 0; j <= b.length(); j++) {
            prev[j] = j;
        }
        for (int i = 1; i <= a.length(); i++) {
            curr[0] = i;
            for (int j = 1; j <= b.length(); j++) {
                int cost = a.charAt(i - 1) == b.charAt(j - 1) ? 0 : 1;
                curr[j] = Math.min(Math.min(curr[j - 1] + 1, prev[j] + 1), prev[j - 1] + cost);
            }
            int[] tmp = prev;
            prev = curr;
            curr = tmp;
        }
        return prev[b.length()];
    }

    private int awardXpAndStreak(String userId, int xp) {
        UserStatsEntity stats = userStatsRepository.findById(userId).orElseGet(() -> {
            UserStatsEntity created = new UserStatsEntity();
            created.setUserId(userId);
            return created;
        });
        LocalDate today = LocalDate.now();
        if (stats.getLastStudyDate() == null) {
            stats.setCurrentStreak(1);
            stats.setTodayXp(xp);
        } else if (stats.getLastStudyDate().equals(today)) {
            stats.setTodayXp(stats.getTodayXp() + xp);
        } else if (stats.getLastStudyDate().equals(today.minusDays(1))) {
            stats.setCurrentStreak(stats.getCurrentStreak() + 1);
            stats.setTodayXp(xp);
        } else {
            stats.setCurrentStreak(1);
            stats.setTodayXp(xp);
        }
        stats.setBestStreak(Math.max(stats.getBestStreak(), stats.getCurrentStreak()));
        stats.setTotalXp(stats.getTotalXp() + xp);
        stats.setLastStudyDate(today);
        userStatsRepository.save(stats);
        return stats.getTotalXp();
    }
}
