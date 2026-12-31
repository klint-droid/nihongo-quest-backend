-- V4: Speaking attempts, vocabulary SRS mastery, writing attempts, and expanded N5 content

CREATE TABLE speaking_attempts (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    user_id VARCHAR(64) NOT NULL,
    prompt_id VARCHAR(64) NOT NULL,
    overall_score INT NULL,
    accuracy_score INT NULL,
    fluency_score INT NULL,
    xp_awarded INT NOT NULL DEFAULT 5,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_speaking_user (user_id),
    CONSTRAINT fk_speaking_attempt_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_speaking_attempt_prompt FOREIGN KEY (prompt_id) REFERENCES speaking_prompts (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE vocabulary_progress (
    user_id VARCHAR(64) NOT NULL,
    phrase_id VARCHAR(64) NOT NULL,
    mastery_level INT NOT NULL DEFAULT 1,
    review_count INT NOT NULL DEFAULT 1,
    last_reviewed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, phrase_id),
    CONSTRAINT fk_vocab_prog_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_vocab_prog_phrase FOREIGN KEY (phrase_id) REFERENCES phrases (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE writing_attempts (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    user_id VARCHAR(64) NOT NULL,
    kana_id VARCHAR(64) NOT NULL,
    stroke_count INT NOT NULL,
    xp_awarded INT NOT NULL DEFAULT 5,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_writing_user (user_id),
    CONSTRAINT fk_writing_attempt_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_writing_attempt_kana FOREIGN KEY (kana_id) REFERENCES kana_characters (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Populate phrases & exercises for Unit 2 and Unit 3 lessons
INSERT IGNORE INTO phrases (id, lesson_id, japanese, furigana, romaji, english, category, example_sentence, example_translation, notes) VALUES
('p-202-1', 'lesson-202', 'わたしは がくせいです', '私は学生です', 'Watashi wa gakusei desu', 'I am a student', 'Grammar', 'わたしは がくせいです。', 'I am a student.', 'は marks the topic and is pronounced "wa".'),
('p-202-2', 'lesson-202', 'これは ほんです', 'これは本です', 'Kore wa hon desu', 'This is a book', 'Grammar', 'これは わたし の ほんです。', 'This is my book.', 'Use です at the end for polite statements.'),
('p-203-1', 'lesson-203', 'コーヒーを おねがいします', NULL, 'Koohii o onegaishimasu', 'Coffee, please', 'Cafe', 'アイスコーヒーを おねがいします。', 'Iced coffee, please.', 'Katakana word borrowed from English.'),
('p-203-2', 'lesson-203', 'おかいけい おねがいします', 'お会計お願いします', 'Okaikei onegaishimasu', 'The check, please', 'Cafe', 'すみません、おかいけい おねがいします。', 'Excuse me, the check please.', 'Handy phrase at restaurants and cafes.'),
('p-301-1', 'lesson-301', 'いち', '一', 'Ichi', 'One (1)', 'Numbers', 'ひとつ / いち', 'One', 'Core counting number.'),
('p-301-2', 'lesson-301', 'に', '二', 'Ni', 'Two (2)', 'Numbers', 'にじです。', 'It is 2 o''clock.', 'Used for clock hours and math.'),
('p-301-3', 'lesson-301', 'さん', '三', 'San', 'Three (3)', 'Numbers', 'さんじに あいましょう。', 'Let''s meet at 3 o''clock.', 'Keep the "n" crisp.'),
('p-301-4', 'lesson-301', 'よん', '四', 'Yon', 'Four (4)', 'Numbers', 'よんばん', 'Number 4', 'Preferred over "shi" in everyday speech.'),
('p-301-5', 'lesson-301', 'ご', '五', 'Go', 'Five (5)', 'Numbers', 'ごふん', 'Five minutes', 'Short crisp vowel.'),
('p-302-1', 'lesson-302', 'えきは どこですか', '駅はどこですか', 'Eki wa doko desu ka', 'Where is the station?', 'Directions', 'すみません、えきは どこですか。', 'Excuse me, where is the station?', 'Add すみません at the start to be polite.');

INSERT IGNORE INTO exercises (id, lesson_id, order_index, kind, prompt, japanese_prompt, romaji_hint, audio_hint, explanation) VALUES
('ex-202-1', 'lesson-202', 1, 'multiple_choice', 'How is the topic particle は pronounced in a sentence?', 'わたしは がくせいです', 'Watashi wa gakusei desu', NULL, 'When used as a topic particle, は is always pronounced "wa".'),
('ex-202-2', 'lesson-202', 2, 'multiple_choice', 'Which ending makes a simple Japanese statement polite?', NULL, NULL, NULL, 'Ending a noun sentence with です (desu) makes it polite.'),
('ex-203-1', 'lesson-203', 1, 'listen_select', 'What is the customer asking for?', 'コーヒーを おねがいします', 'Koohii o onegaishimasu', 'Cafe order', 'コーヒー (koohii) means coffee, and を おねがいします means "please".'),
('ex-203-2', 'lesson-203', 2, 'multiple_choice', 'How do you politely ask for the bill?', NULL, NULL, NULL, 'おかいけい おねがいします means "the check/bill, please".'),
('ex-301-1', 'lesson-301', 1, 'multiple_choice', 'Which number is さん?', 'さん', 'San', NULL, 'いち (1), に (2), さん (3).'),
('ex-301-2', 'lesson-301', 2, 'multiple_choice', 'Which Japanese word means "five"?', NULL, NULL, NULL, 'ご (go) is the Japanese word for five.'),
('ex-302-1', 'lesson-302', 1, 'multiple_choice', 'What does えきは どこですか mean?', 'えきは どこですか', 'Eki wa doko desu ka', NULL, 'えき means station and どこ means where.');

INSERT IGNORE INTO exercise_options (id, exercise_id, order_index, label, sublabel, is_correct) VALUES
('opt-202-1-a', 'ex-202-1', 1, 'ha', NULL, 0),
('opt-202-1-b', 'ex-202-1', 2, 'wa', NULL, 1),
('opt-202-1-c', 'ex-202-1', 3, 'ba', NULL, 0),
('opt-202-1-d', 'ex-202-1', 4, 'ga', NULL, 0),
('opt-202-2-a', 'ex-202-2', 1, 'です', 'desu', 1),
('opt-202-2-b', 'ex-202-2', 2, 'おちゃ', 'ocha', 0),
('opt-202-2-c', 'ex-202-2', 3, 'はい', 'hai', 0),
('opt-202-2-d', 'ex-202-2', 4, 'どこ', 'doko', 0),
('opt-203-1-a', 'ex-203-1', 1, 'Green tea', NULL, 0),
('opt-203-1-b', 'ex-203-1', 2, 'Coffee, please', NULL, 1),
('opt-203-1-c', 'ex-203-1', 3, 'The menu', NULL, 0),
('opt-203-1-d', 'ex-203-1', 4, 'The station', NULL, 0),
('opt-203-2-a', 'ex-203-2', 1, 'おかいけい おねがいします', 'Okaikei onegaishimasu', 1),
('opt-203-2-b', 'ex-203-2', 2, 'はじめまして', 'Hajimemashite', 0),
('opt-203-2-c', 'ex-203-2', 3, 'おはようございます', 'Ohayou gozaimasu', 0),
('opt-203-2-d', 'ex-203-2', 4, 'いいえ', 'Iie', 0),
('opt-301-1-a', 'ex-301-1', 1, 'One (1)', NULL, 0),
('opt-301-1-b', 'ex-301-1', 2, 'Two (2)', NULL, 0),
('opt-301-1-c', 'ex-301-1', 3, 'Three (3)', NULL, 1),
('opt-301-1-d', 'ex-301-1', 4, 'Five (5)', NULL, 0),
('opt-301-2-a', 'ex-301-2', 1, 'いち', 'ichi', 0),
('opt-301-2-b', 'ex-301-2', 2, 'よん', 'yon', 0),
('opt-301-2-c', 'ex-301-2', 3, 'ご', 'go', 1),
('opt-301-2-d', 'ex-301-2', 4, 'に', 'ni', 0),
('opt-302-1-a', 'ex-302-1', 1, 'Where is the station?', NULL, 1),
('opt-302-1-b', 'ex-302-1', 2, 'Nice to meet you.', NULL, 0),
('opt-302-1-c', 'ex-302-1', 3, 'How much is tea?', NULL, 0),
('opt-302-1-d', 'ex-302-1', 4, 'Good evening.', NULL, 0);

-- Extra beginner Kana characters for writing practice
INSERT IGNORE INTO kana_characters (id, `character`, romaji, script, stroke_count, mnemonic, example_word, example_reading, example_meaning) VALUES
('h-ka', 'か', 'ka', 'hiragana', 3, 'Looks like a sharp karate chop with a mark beside it.', 'かさ', 'kasa', 'umbrella'),
('h-ki', 'き', 'ki', 'hiragana', 4, 'Looks like an old-fashioned skeleton key.', 'きって', 'kitte', 'stamp'),
('h-ku', 'く', 'ku', 'hiragana', 1, 'A cuckoo bird''s open beak saying "koo".', 'くつ', 'kutsu', 'shoes'),
('h-ke', 'け', 'ke', 'hiragana', 3, 'Shaped like a wooden sake keg.', 'けさ', 'kesa', 'this morning'),
('h-ko', 'こ', 'ko', 'hiragana', 2, 'Two koi fish swimming across a pond.', 'こえ', 'koe', 'voice');
