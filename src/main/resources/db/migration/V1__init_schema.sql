-- Nihongo Quest MySQL 8 Schema (utf8mb4 for full Japanese kana/kanji support)

CREATE TABLE users (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    display_name VARCHAR(100) NOT NULL,
    username VARCHAR(60) NOT NULL UNIQUE,
    email VARCHAR(160) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    avatar_emoji VARCHAR(16) NOT NULL DEFAULT '🦊',
    level_title VARCHAR(80) NOT NULL DEFAULT 'Hiragana Explorer',
    experience_level VARCHAR(40) NOT NULL DEFAULT 'complete_beginner',
    daily_goal_minutes INT NOT NULL DEFAULT 10,
    daily_xp_target INT NOT NULL DEFAULT 40,
    joined_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE user_stats (
    user_id VARCHAR(64) NOT NULL PRIMARY KEY,
    total_xp INT NOT NULL DEFAULT 0,
    today_xp INT NOT NULL DEFAULT 0,
    current_streak INT NOT NULL DEFAULT 0,
    best_streak INT NOT NULL DEFAULT 0,
    hearts INT NOT NULL DEFAULT 5,
    max_hearts INT NOT NULL DEFAULT 5,
    lessons_completed INT NOT NULL DEFAULT 0,
    words_learned INT NOT NULL DEFAULT 0,
    last_study_date DATE NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_stats_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE refresh_tokens (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    user_id VARCHAR(64) NOT NULL,
    token_hash VARCHAR(128) NOT NULL UNIQUE,
    expires_at TIMESTAMP NOT NULL,
    revoked TINYINT(1) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_refresh_user (user_id),
    CONSTRAINT fk_refresh_tokens_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE courses (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    subtitle VARCHAR(160) NOT NULL,
    jlpt_level VARCHAR(10) NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE learning_units (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    course_id VARCHAR(64) NOT NULL,
    order_index INT NOT NULL,
    title VARCHAR(140) NOT NULL,
    japanese_title VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL,
    accent_color VARCHAR(24) NOT NULL DEFAULT 'primary',
    INDEX idx_unit_course (course_id),
    CONSTRAINT fk_unit_course FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE lessons (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    unit_id VARCHAR(64) NOT NULL,
    order_index INT NOT NULL,
    title VARCHAR(140) NOT NULL,
    subtitle VARCHAR(180) NOT NULL,
    japanese_preview VARCHAR(80) NOT NULL,
    lesson_type VARCHAR(32) NOT NULL,
    estimated_minutes INT NOT NULL DEFAULT 5,
    xp_reward INT NOT NULL DEFAULT 15,
    default_status VARCHAR(24) NOT NULL DEFAULT 'available',
    INDEX idx_lesson_unit (unit_id),
    CONSTRAINT fk_lesson_unit FOREIGN KEY (unit_id) REFERENCES learning_units (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE phrases (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    lesson_id VARCHAR(64) NULL,
    japanese VARCHAR(120) NOT NULL,
    furigana VARCHAR(120) NULL,
    romaji VARCHAR(160) NOT NULL,
    english VARCHAR(200) NOT NULL,
    category VARCHAR(60) NOT NULL,
    example_sentence VARCHAR(255) NULL,
    example_translation VARCHAR(255) NULL,
    notes VARCHAR(255) NULL,
    INDEX idx_phrase_lesson (lesson_id),
    CONSTRAINT fk_phrase_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE exercises (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    lesson_id VARCHAR(64) NOT NULL,
    order_index INT NOT NULL DEFAULT 1,
    kind VARCHAR(32) NOT NULL,
    prompt VARCHAR(255) NOT NULL,
    japanese_prompt VARCHAR(140) NULL,
    romaji_hint VARCHAR(140) NULL,
    audio_hint VARCHAR(140) NULL,
    explanation VARCHAR(255) NOT NULL,
    INDEX idx_exercise_lesson (lesson_id),
    CONSTRAINT fk_exercise_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE exercise_options (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    exercise_id VARCHAR(64) NOT NULL,
    order_index INT NOT NULL DEFAULT 1,
    label VARCHAR(160) NOT NULL,
    sublabel VARCHAR(160) NULL,
    is_correct TINYINT(1) NOT NULL DEFAULT 0,
    INDEX idx_option_exercise (exercise_id),
    CONSTRAINT fk_option_exercise FOREIGN KEY (exercise_id) REFERENCES exercises (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE kana_characters (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    `character` VARCHAR(16) NOT NULL,
    romaji VARCHAR(24) NOT NULL,
    script VARCHAR(24) NOT NULL,
    stroke_count INT NOT NULL,
    mnemonic VARCHAR(255) NOT NULL,
    example_word VARCHAR(64) NOT NULL,
    example_reading VARCHAR(64) NOT NULL,
    example_meaning VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE grammar_points (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    pattern VARCHAR(120) NOT NULL,
    title VARCHAR(160) NOT NULL,
    level VARCHAR(16) NOT NULL,
    summary VARCHAR(255) NOT NULL,
    explanation TEXT NOT NULL,
    examples_json JSON NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE speaking_prompts (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    title VARCHAR(140) NOT NULL,
    japanese VARCHAR(160) NOT NULL,
    romaji VARCHAR(200) NOT NULL,
    english VARCHAR(200) NOT NULL,
    difficulty VARCHAR(32) NOT NULL,
    tip VARCHAR(255) NOT NULL,
    category VARCHAR(32) NOT NULL,
    target_duration_ms INT NOT NULL,
    reference_wave_json JSON NOT NULL,
    chunks_json JSON NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE achievements (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    description VARCHAR(255) NOT NULL,
    icon VARCHAR(40) NOT NULL,
    target INT NOT NULL,
    xp_bonus INT NOT NULL,
    category VARCHAR(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE user_lesson_progress (
    user_id VARCHAR(64) NOT NULL,
    lesson_id VARCHAR(64) NOT NULL,
    status VARCHAR(24) NOT NULL,
    best_accuracy INT NOT NULL DEFAULT 0,
    xp_earned INT NOT NULL DEFAULT 0,
    completed_at TIMESTAMP NULL,
    PRIMARY KEY (user_id, lesson_id),
    CONSTRAINT fk_progress_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_progress_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
