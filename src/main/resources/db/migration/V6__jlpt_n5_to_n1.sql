-- Phase 1: Expand Nihongo Quest from N5 to full JLPT N5-N1 structure
-- Note: Separate ALTER TABLE statements are used for TiDB Cloud MySQL compatibility.

ALTER TABLE phrases ADD COLUMN jlpt_level VARCHAR(10) NOT NULL DEFAULT 'N5';
ALTER TABLE speaking_prompts ADD COLUMN jlpt_level VARCHAR(10) NOT NULL DEFAULT 'N5';

CREATE TABLE IF NOT EXISTS kanji_characters (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    `character` VARCHAR(16) NOT NULL,
    onyomi VARCHAR(80) NULL,
    kunyomi VARCHAR(80) NULL,
    meaning VARCHAR(120) NOT NULL,
    stroke_count INT NOT NULL DEFAULT 1,
    jlpt_level VARCHAR(10) NOT NULL DEFAULT 'N5',
    example_word VARCHAR(64) NULL,
    example_reading VARCHAR(64) NULL,
    example_meaning VARCHAR(120) NULL,
    INDEX idx_kanji_level (jlpt_level)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed JLPT N4, N3, N2, and N1 courses (N5 remains is_active = 1 by default)
INSERT INTO courses (id, title, subtitle, jlpt_level, is_active) VALUES
('course-jp-n4', 'Elementary Japanese', 'JLPT N4 Daily Life & Plans', 'N4', 0),
('course-jp-n3', 'Intermediate Japanese', 'JLPT N3 Everyday Fluency', 'N3', 0),
('course-jp-n2', 'Upper Intermediate', 'JLPT N2 Workplace & Media', 'N2', 0),
('course-jp-n1', 'Advanced Mastery', 'JLPT N1 Nuance & Reading', 'N1', 0);

-- Starter units for N4-N1
INSERT INTO learning_units (id, course_id, order_index, title, japanese_title, description, accent_color) VALUES
('unit-n4-1', 'course-jp-n4', 1, 'Unit 1: Plans & Polite Requests', 'まいにちのよてい', 'Use te-form requests, intentions, and everyday N4 expressions.', 'primary'),
('unit-n3-1', 'course-jp-n3', 1, 'Unit 1: Opinions & Reasons', 'いけんとりゆう', 'Explain your thoughts clearly and connect ideas naturally.', 'accent'),
('unit-n2-1', 'course-jp-n2', 1, 'Unit 1: Workplace & Nuance', 'しごととひょうげん', 'Master formal phrasing, contrasts, and business communication.', 'info'),
('unit-n1-1', 'course-jp-n1', 1, 'Unit 1: Formal Rhetoric', 'こうきゅうひょうげん', 'Navigate literary patterns, nuanced arguments, and formal texts.', 'primary');

-- Starter lessons for N4-N1
INSERT INTO lessons (id, unit_id, order_index, title, subtitle, japanese_preview, lesson_type, estimated_minutes, xp_reward, default_status) VALUES
('lesson-n4-101', 'unit-n4-1', 1, 'Te-form Requests', '〜てください / 〜てもいい', 'てフォーム', 'grammar', 6, 25, 'available'),
('lesson-n4-102', 'unit-n4-1', 2, 'Making Weekend Plans', 'Invitations & schedules', 'よてい', 'vocabulary', 6, 25, 'locked'),
('lesson-n3-101', 'unit-n3-1', 1, 'Sharing Opinions', '〜と思う・〜らしい', 'とおもう', 'grammar', 7, 30, 'available'),
('lesson-n3-102', 'unit-n3-1', 2, 'Explaining Reasons', 'Natural N3 connectors', 'りゆう', 'vocabulary', 7, 30, 'locked'),
('lesson-n2-101', 'unit-n2-1', 1, 'Formal Workplace Phrases', 'Polite emails & meetings', 'けいご', 'grammar', 8, 35, 'available'),
('lesson-n2-102', 'unit-n2-1', 2, 'Contrast & Nuance', '〜にもかかわらず・〜一方', 'いっぽう', 'vocabulary', 8, 35, 'locked'),
('lesson-n1-101', 'unit-n1-1', 1, 'Formal Written Patterns', '〜にかかわらず・〜をもって', 'にかかわらず', 'grammar', 9, 40, 'available'),
('lesson-n1-102', 'unit-n1-1', 2, 'Nuanced Reasoning', 'Advanced N1 rhetoric', 'ろんり', 'review', 9, 45, 'locked');

-- Starter vocabulary phrases tagged by JLPT level
INSERT INTO phrases (id, lesson_id, japanese, furigana, romaji, english, category, example_sentence, example_translation, notes, jlpt_level) VALUES
('p-n4-1', 'lesson-n4-101', 'よてい', '予定', 'yotei', 'Plan / Schedule', 'Daily Life', '週末の予定はありますか。', 'Do you have plans for the weekend?', 'Very common in N4 invitations and travel talk.', 'N4'),
('p-n4-2', 'lesson-n4-101', 'しゅっぱつ', '出発', 'shuppatsu', 'Departure', 'Travel', '電車は九時に出発します。', 'The train departs at nine.', 'Pairs often with する.', 'N4'),
('p-n4-3', 'lesson-n4-102', 'けいけん', '経験', 'keiken', 'Experience', 'Daily Life', 'いい経験になりました。', 'It was a good experience.', 'Refers to personal experience gained over time.', 'N4'),
('p-n3-1', 'lesson-n3-101', 'いけん', '意見', 'iken', 'Opinion', 'Conversation', 'あなたの意見を聞かせてください。', 'Please let me hear your opinion.', 'Frequently paired with がある or を言う.', 'N3'),
('p-n3-2', 'lesson-n3-102', 'りゆう', '理由', 'riyuu', 'Reason', 'Conversation', '遅れた理由を説明します。', 'I will explain the reason I was late.', 'More formal than わけ in many contexts.', 'N3'),
('p-n2-1', 'lesson-n2-101', 'しょうち', '承知', 'shouchi', 'Acknowledgment (humble)', 'Business', '承知いたしました。', 'Understood / Certainly.', 'Standard polite confirmation in business Japanese.', 'N2'),
('p-n2-2', 'lesson-n2-102', 'いっぽう', '一方', 'ippou', 'On the other hand', 'Formal', '彼は優しい一方、厳しい面もある。', 'He is kind, yet he also has a strict side.', 'Used to contrast two aspects of one topic.', 'N2'),
('p-n1-1', 'lesson-n1-101', 'きわめて', '極めて', 'kiwamete', 'Extremely / Exceedingly', 'Formal', 'この問題は極めて重要だ。', 'This issue is extremely important.', 'Common in academic writing and news editorials.', 'N1'),
('p-n1-2', 'lesson-n1-102', 'かんれん', '関連', 'kanren', 'Relevance / Connection', 'Formal', '関連する資料をご確認ください。', 'Please check the related materials.', 'Frequently appears in formal N1 passages.', 'N1');

-- Starter exercises for N4-N1 first lessons
INSERT INTO exercises (id, lesson_id, order_index, kind, prompt, japanese_prompt, romaji_hint, audio_hint, explanation) VALUES
('ex-n4-101-1', 'lesson-n4-101', 1, 'multiple_choice', 'Which pattern politely asks "May I ~?"', '〜てもいいですか', '~ te mo ii desu ka', NULL, 'Te-form + もいいですか asks permission politely.'),
('ex-n4-101-2', 'lesson-n4-101', 2, 'multiple_choice', 'What does 予定 (よてい) mean?', '予定', 'yotei', NULL, '予定 (よてい) means a schedule, plan, or arrangement.'),
('ex-n3-101-1', 'lesson-n3-101', 1, 'multiple_choice', 'What nuance does 〜らしい carry?', '〜らしい', '~ rashii', NULL, '〜らしい expresses something based on hearsay or reliable information.'),
('ex-n2-101-1', 'lesson-n2-101', 1, 'multiple_choice', 'Which reply is most appropriate for a client in business Japanese?', '承知いたしました', 'shouchi itashimashita', NULL, '承知いたしました is the standard humble way to say "Certainly / Understood".'),
('ex-n1-101-1', 'lesson-n1-101', 1, 'multiple_choice', 'What does 〜にかかわらず mean?', '〜にかかわらず', '~ ni kakawarazu', NULL, '〜にかかわらず means "regardless of" or "no matter".');

INSERT INTO exercise_options (id, exercise_id, order_index, label, sublabel, is_correct) VALUES
('opt-n4-101-1a', 'ex-n4-101-1', 1, '〜てもいいですか', 'May I ~?', 1),
('opt-n4-101-1b', 'ex-n4-101-1', 2, '〜てはいけません', 'Must not ~', 0),
('opt-n4-101-1c', 'ex-n4-101-1', 3, '〜たことがあります', 'Have done before', 0),
('opt-n4-101-2a', 'ex-n4-101-2', 1, 'Plan / Schedule', 'よてい', 1),
('opt-n4-101-2b', 'ex-n4-101-2', 2, 'Station', 'えき', 0),
('opt-n4-101-2c', 'ex-n4-101-2', 3, 'Weather', 'てんき', 0),
('opt-n3-101-1a', 'ex-n3-101-1', 1, 'It seems / I heard that', 'hearsay nuance', 1),
('opt-n3-101-1b', 'ex-n3-101-1', 2, 'Must never do', 'prohibition', 0),
('opt-n3-101-1c', 'ex-n3-101-1', 3, 'Want to try doing', 'desire', 0),
('opt-n2-101-1a', 'ex-n2-101-1', 1, '承知いたしました', 'Humble business reply', 1),
('opt-n2-101-1b', 'ex-n2-101-1', 2, 'わかったよ', 'Casual reply', 0),
('opt-n2-101-1c', 'ex-n2-101-1', 3, '了解', 'Internal/casual', 0),
('opt-n1-101-1a', 'ex-n1-101-1', 1, 'Regardless of', 'formal written form', 1),
('opt-n1-101-1b', 'ex-n1-101-1', 2, 'Just before', 'temporal form', 0),
('opt-n1-101-1c', 'ex-n1-101-1', 3, 'As a favor to', 'benefactive form', 0);

-- Starter grammar points for N4-N1
INSERT INTO grammar_points (id, pattern, title, level, summary, explanation, examples_json) VALUES
('g-n4-1', '〜てもいいですか', 'Asking Permission', 'N4', 'Ask politely if you are allowed to do something.', 'Attach もいいですか to the te-form of a verb to politely request permission.', '[{"japanese":"ここに座ってもいいですか。","romaji":"Koko ni suwatte mo ii desu ka.","english":"May I sit here?"},{"japanese":"写真を撮ってもいいですか。","romaji":"Shashin o totte mo ii desu ka.","english":"May I take a photo?"}]'),
('g-n3-1', '〜ことにする', 'Deciding To Do Something', 'N3', 'Express a personal decision you just made.', 'Attach ことにする to dictionary-form or ない-form verbs to express a conscious choice.', '[{"japanese":"毎日日本語を勉強することにしました。","romaji":"Mainichi nihongo o benkyou suru koto ni shimashita.","english":"I decided to study Japanese every day."}]'),
('g-n2-1', '〜にもかかわらず', 'Despite / In Spite Of', 'N2', 'Contrast an expected result with what actually happened.', 'Used in formal speech and writing to express "even though" with a strong sense of surprise or contrast.', '[{"japanese":"雨にもかかわらず、多くの人が集まった。","romaji":"Ame ni mo kakawarazu, ooku no hito ga atsumatta.","english":"Despite the rain, many people gathered."}]'),
('g-n1-1', '〜にかかわらず', 'Regardless Of', 'N1', 'State that a rule or result applies without exception.', 'Follows nouns or contrasting verb pairs (positive + negative) to indicate something holds true regardless of conditions.', '[{"japanese":"経験の有無にかかわらず応募できます。","romaji":"Keiken no umu ni kakawarazu oubo dekimasu.","english":"You can apply regardless of prior experience."}]');

-- Seed initial Kanji bank across N5-N1 (foundation for Phase 2 Kanji Trainer)
INSERT INTO kanji_characters (id, `character`, onyomi, kunyomi, meaning, stroke_count, jlpt_level, example_word, example_reading, example_meaning) VALUES
('kj-n5-1', '日', 'ニチ, ジツ', 'ひ, か', 'Day / Sun', 4, 'N5', '日本', 'にほん', 'Japan'),
('kj-n5-2', '水', 'スイ', 'みず', 'Water', 4, 'N5', '水曜日', 'すいようび', 'Wednesday'),
('kj-n5-3', '学', 'ガク', 'まな.ぶ', 'Study / Learn', 8, 'N5', '学生', 'がくせい', 'Student'),
('kj-n4-1', '旅', 'リョ', 'たび', 'Travel / Trip', 10, 'N4', '旅行', 'りょこう', 'Travel'),
('kj-n4-2', '計', 'ケイ', 'はか.る', 'Plan / Measure', 9, 'N4', '計画', 'けいかく', 'Plan'),
('kj-n4-3', '駅', 'エキ', NULL, 'Station', 14, 'N4', '東京駅', 'とうきょうえき', 'Tokyo Station'),
('kj-n3-1', '経', 'ケイ, キョウ', 'へ.る', 'Pass through / Experience', 11, 'N3', '経験', 'けいけん', 'Experience'),
('kj-n3-2', '想', 'ソウ', NULL, 'Idea / Thought', 13, 'N3', '感想', 'かんそう', 'Impression'),
('kj-n2-1', '承', 'ショウ', 'うけたまわ.る', 'Consent / Acknowledge', 8, 'N2', '承知', 'しょうち', 'Acknowledgment'),
('kj-n2-2', '際', 'サイ', 'きわ', 'Occasion / Edge', 14, 'N2', '国際', 'こくさい', 'International'),
('kj-n1-1', '極', 'キョク, ゴク', 'きわ.める', 'Extreme / Pole', 12, 'N1', '極めて', 'きわめて', 'Extremely'),
('kj-n1-2', '論', 'ロン', NULL, 'Argument / Theory', 15, 'N1', '論文', 'ろんぶん', 'Thesis / Paper');
