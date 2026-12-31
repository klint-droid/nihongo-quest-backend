-- Seed Japanese JLPT N5 beginner content matching the mobile app data models

INSERT INTO courses (id, title, subtitle, jlpt_level, is_active) VALUES
('course-jp-n5', 'Japanese Foundations', 'JLPT N5 Beginner Path', 'N5', 1);

INSERT INTO learning_units (id, course_id, order_index, title, japanese_title, description, accent_color) VALUES
('unit-1', 'course-jp-n5', 1, 'Unit 1: First Sounds & Greetings', 'はじめまして', 'Meet Hiragana vowels and start greeting people naturally.', 'primary'),
('unit-2', 'course-jp-n5', 2, 'Unit 2: Cafe & Essentials', 'カフェとまいにち', 'Order drinks politely and build your first N5 sentences.', 'accent'),
('unit-3', 'course-jp-n5', 3, 'Unit 3: Getting Around', 'えきとまち', 'Ask for stations, numbers, and polite directions.', 'info');

INSERT INTO lessons (id, unit_id, order_index, title, subtitle, japanese_preview, lesson_type, estimated_minutes, xp_reward, default_status) VALUES
('lesson-101', 'unit-1', 1, 'Hiragana Vowels', 'あ・い・う・え・お', 'あいうえお', 'kana', 4, 15, 'available'),
('lesson-102', 'unit-1', 2, 'Daily Greetings', 'Hello, goodbye & thanks', 'こんにちは', 'vocabulary', 5, 20, 'available'),
('lesson-103', 'unit-1', 3, 'Polite Introductions', 'Saying your name', 'はじめまして', 'speaking', 5, 20, 'available'),
('lesson-201', 'unit-2', 1, 'Drinks & Ordering', 'Water, tea, please', 'おちゃ', 'vocabulary', 5, 20, 'available'),
('lesson-202', 'unit-2', 2, 'A は B です Pattern', 'Core polite grammar', 'は / です', 'grammar', 6, 25, 'locked'),
('lesson-203', 'unit-2', 3, 'Listening Check: Cafe', 'Understand quick orders', 'きく', 'listening', 5, 25, 'locked'),
('lesson-301', 'unit-3', 1, 'Numbers 1–10', 'いち・に・さん', '一二三', 'vocabulary', 5, 20, 'locked'),
('lesson-302', 'unit-3', 2, 'Unit Review Quest', 'Mix of vocab & listening', 'ふくしゅう', 'review', 7, 30, 'locked');

INSERT INTO phrases (id, lesson_id, japanese, furigana, romaji, english, category, example_sentence, example_translation, notes) VALUES
('p-101-1', 'lesson-101', 'あ', NULL, 'a', 'Sound "ah" as in father', 'Vowels', NULL, NULL, NULL),
('p-101-2', 'lesson-101', 'い', NULL, 'i', 'Sound "ee" as in see', 'Vowels', NULL, NULL, NULL),
('p-101-3', 'lesson-101', 'う', NULL, 'u', 'Sound "oo" as in moon', 'Vowels', NULL, NULL, NULL),
('v-1', 'lesson-102', 'こんにちは', NULL, 'Konnichiwa', 'Hello / Good afternoon', 'Greetings', 'こんにちは、元気ですか？', 'Hello, how are you?', 'Used during the daytime from late morning until dusk.'),
('v-2', 'lesson-102', 'ありがとう', NULL, 'Arigatou', 'Thank you', 'Greetings', 'ありがとう、助かりました。', 'Thank you, that helped a lot.', 'Add ございます (gozaimasu) for polite situations.'),
('v-3', 'lesson-102', 'すみません', NULL, 'Sumimasen', 'Excuse me / Sorry', 'Essentials', 'すみません、駅はどこですか？', 'Excuse me, where is the station?', 'Super versatile phrase for getting attention politely.'),
('p-103-1', 'lesson-103', 'はじめまして', NULL, 'Hajimemashite', 'Nice to meet you', 'Intro', NULL, NULL, NULL),
('p-103-2', 'lesson-103', 'わたしは〜です', NULL, 'Watashi wa ~ desu', 'I am ~', 'Intro', NULL, NULL, NULL),
('v-4', 'lesson-201', 'おねがいします', NULL, 'Onegaishimasu', 'Please (request)', 'Essentials', 'みずをおねがいします。', 'Water, please.', 'Used when ordering food or asking someone for a favor.'),
('v-5', 'lesson-201', 'みず', '水', 'Mizu', 'Water', 'Food & Drink', 'つめたいみずが好きです。', 'I like cold water.', NULL),
('v-6', 'lesson-201', 'おちゃ', 'お茶', 'Ocha', 'Tea (green tea)', 'Food & Drink', 'あたたかいおちゃを飲みます。', 'I drink warm tea.', NULL),
('v-7', NULL, 'はい', NULL, 'Hai', 'Yes', 'Essentials', 'はい、わかりました。', 'Yes, I understand.', NULL),
('v-8', NULL, 'いいえ', NULL, 'Iie', 'No / Not at all', 'Essentials', 'いいえ、だいじょうぶです。', 'No, it is okay.', NULL);

INSERT INTO exercises (id, lesson_id, order_index, kind, prompt, japanese_prompt, romaji_hint, audio_hint, explanation) VALUES
('ex-101-1', 'lesson-101', 1, 'character_match', 'Which sound does this Hiragana character make?', 'あ', NULL, NULL, 'あ is pronounced "a" (ah). Remember the round apple shape!'),
('ex-101-2', 'lesson-101', 2, 'character_match', 'Select the matching Hiragana for "i".', NULL, 'i (ee)', NULL, 'い looks like two eels swimming side by side and sounds like "ee".'),
('ex-102-1', 'lesson-102', 1, 'multiple_choice', 'What does this greeting mean?', 'こんにちは', 'Konnichiwa', NULL, 'こんにちは (konnichiwa) is the standard polite daytime greeting.'),
('ex-102-2', 'lesson-102', 2, 'multiple_choice', 'How do you say "Thank you" in Japanese?', NULL, NULL, NULL, 'ありがとう (arigatou) means thank you. Add ございます to be extra polite!'),
('ex-102-3', 'lesson-102', 3, 'listen_select', 'Pick the phrase you would use to politely get attention.', 'すみません', 'Sumimasen', 'Slow, polite tone', 'すみません (sumimasen) works for both "excuse me" and polite apologies.'),
('ex-103-1', 'lesson-103', 1, 'multiple_choice', 'Which phrase means "Nice to meet you"?', NULL, NULL, NULL, 'はじめまして (hajimemashite) is used when meeting someone for the very first time.'),
('ex-201-1', 'lesson-201', 1, 'multiple_choice', 'What does おちゃ mean?', 'おちゃ', 'Ocha', NULL, 'おちゃ (ocha) means tea, usually Japanese green tea.');

INSERT INTO exercise_options (id, exercise_id, order_index, label, sublabel, is_correct) VALUES
('opt-101-1-a', 'ex-101-1', 1, 'a', 'as in father', 1),
('opt-101-1-b', 'ex-101-1', 2, 'i', 'as in see', 0),
('opt-101-1-c', 'ex-101-1', 3, 'u', 'as in moon', 0),
('opt-101-1-d', 'ex-101-1', 4, 'o', 'as in more', 0),
('opt-101-2-a', 'ex-101-2', 1, 'え', NULL, 0),
('opt-101-2-b', 'ex-101-2', 2, 'い', NULL, 1),
('opt-101-2-c', 'ex-101-2', 3, 'う', NULL, 0),
('opt-101-2-d', 'ex-101-2', 4, 'お', NULL, 0),
('opt-102-1-a', 'ex-102-1', 1, 'Thank you', NULL, 0),
('opt-102-1-b', 'ex-102-1', 2, 'Hello / Good afternoon', NULL, 1),
('opt-102-1-c', 'ex-102-1', 3, 'Excuse me', NULL, 0),
('opt-102-1-d', 'ex-102-1', 4, 'Good night', NULL, 0),
('opt-102-2-a', 'ex-102-2', 1, 'すみません', 'Sumimasen', 0),
('opt-102-2-b', 'ex-102-2', 2, 'こんにちは', 'Konnichiwa', 0),
('opt-102-2-c', 'ex-102-2', 3, 'ありがとう', 'Arigatou', 1),
('opt-102-2-d', 'ex-102-2', 4, 'いいえ', 'Iie', 0),
('opt-102-3-a', 'ex-102-3', 1, 'Excuse me / Sorry', NULL, 1),
('opt-102-3-b', 'ex-102-3', 2, 'Yes, I agree', NULL, 0),
('opt-102-3-c', 'ex-102-3', 3, 'Green tea', NULL, 0),
('opt-102-3-d', 'ex-102-3', 4, 'See you tomorrow', NULL, 0),
('opt-103-1-a', 'ex-103-1', 1, 'はじめまして', 'Hajimemashite', 1),
('opt-103-1-b', 'ex-103-1', 2, 'おちゃ', 'Ocha', 0),
('opt-103-1-c', 'ex-103-1', 3, 'いいえ', 'Iie', 0),
('opt-103-1-d', 'ex-103-1', 4, 'みず', 'Mizu', 0),
('opt-201-1-a', 'ex-201-1', 1, 'Water', NULL, 0),
('opt-201-1-b', 'ex-201-1', 2, 'Tea', NULL, 1),
('opt-201-1-c', 'ex-201-1', 3, 'Coffee', NULL, 0),
('opt-201-1-d', 'ex-201-1', 4, 'Bread', NULL, 0);

INSERT INTO kana_characters (id, `character`, romaji, script, stroke_count, mnemonic, example_word, example_reading, example_meaning) VALUES
('h-a', 'あ', 'a', 'hiragana', 3, 'Looks like an apple with a curved stem on top.', 'あさ', 'asa', 'morning'),
('h-i', 'い', 'i', 'hiragana', 2, 'Two graceful eels swimming side by side.', 'いぬ', 'inu', 'dog'),
('h-u', 'う', 'u', 'hiragana', 2, 'A smiling person bent over like "oo" in look.', 'うみ', 'umi', 'sea'),
('h-e', 'え', 'e', 'hiragana', 2, 'An exotic bird stepping forward with flair.', 'えき', 'eki', 'station'),
('h-o', 'お', 'o', 'hiragana', 3, 'A golfer swinging at a ball saying "oh!"', 'おちゃ', 'ocha', 'tea'),
('k-a', 'ア', 'a', 'katakana', 2, 'Sharp like an axe blade swinging down.', 'アイス', 'aisu', 'ice cream'),
('k-ka', 'カ', 'ka', 'katakana', 2, 'Angular kite frame catching the wind.', 'カフェ', 'kafe', 'cafe'),
('kanji-yama', '山', 'yama', 'kanji', 3, 'Three crisp mountain peaks rising into the sky.', '富士山', 'Fujisan', 'Mount Fuji');

INSERT INTO grammar_points (id, pattern, title, level, summary, explanation, examples_json) VALUES
('g-1', 'A は B です', 'Stating "A is B"', 'N5', 'The core polite sentence builder in Japanese.',
 'Use the topic marker は (pronounced "wa" when used as a particle) right after the topic, then end the sentence with です (desu) to make it polite.',
 '[{"japanese":"わたしは がくせいです。","romaji":"Watashi wa gakusei desu.","english":"I am a student."},{"japanese":"これは おちゃです。","romaji":"Kore wa ocha desu.","english":"This is tea."}]'),
('g-2', '〜ですか', 'Asking Polite Questions', 'N5', 'Turn any polite statement into a question by adding か.',
 'Japanese does not need to flip word order to form questions. Simply add the particle か (ka) at the end of a です sentence and raise your intonation slightly.',
 '[{"japanese":"げんきですか。","romaji":"Genki desu ka?","english":"Are you doing well?"},{"japanese":"えきは どこですか。","romaji":"Eki wa doko desu ka?","english":"Where is the station?"}]'),
('g-3', '〜を おねがいします', 'Ordering Politely', 'N5', 'Ask for an item naturally at cafes and shops.',
 'Place the noun before the object marker を (pronounced "o") and finish with おねがいします (onegaishimasu).',
 '[{"japanese":"みずを おねがいします。","romaji":"Mizu o onegaishimasu.","english":"Water, please."},{"japanese":"ラーメンを おねがいします。","romaji":"Ramen o onegaishimasu.","english":"Ramen, please."}]');

INSERT INTO speaking_prompts (id, title, japanese, romaji, english, difficulty, tip, category, target_duration_ms, reference_wave_json, chunks_json) VALUES
('s-1', 'Polite Morning Greeting', 'おはようございます！', 'Ohayou gozaimasu!', 'Good morning! (polite)', 'Beginner',
 'Keep each syllable evenly timed — no heavy stress accent like in English.', 'pronunciation', 1800,
 '[0.3,0.55,0.72,0.65,0.85,0.4,0.28,0.62,0.78,0.9,0.74,0.68,0.82,0.7,0.58,0.64,0.45,0.25]',
 '[{"text":"おはよう","romaji":"ohayou","meaning":"morning (casual)"},{"text":"ございます","romaji":"gozaimasu","meaning":"polite ending"}]'),
('s-2', 'Expressing Gratitude', 'ありがとうございます。', 'Arigatou gozaimasu.', 'Thank you very much.', 'Beginner',
 'Slightly lengthen the "o" sound at the end of "arigatou".', 'pronunciation', 1950,
 '[0.35,0.68,0.76,0.54,0.84,0.88,0.62,0.3,0.52,0.74,0.86,0.78,0.66,0.8,0.68,0.54,0.38,0.22]',
 '[{"text":"ありがとう","romaji":"arigatou","meaning":"thank you"},{"text":"ございます","romaji":"gozaimasu","meaning":"very much (polite)"}]'),
('s-3', 'Asking for Directions', 'すみません、駅はどこですか？', 'Sumimasen, eki wa doko desu ka?', 'Excuse me, where is the station?', 'Easy',
 'Pronounce "su" softly and lift your pitch at "ka" for a friendly question.', 'listening', 2600,
 '[0.28,0.58,0.72,0.68,0.78,0.42,0.18,0.64,0.74,0.52,0.7,0.84,0.62,0.72,0.68,0.76,0.88,0.46]',
 '[{"text":"すみません","romaji":"sumimasen","meaning":"excuse me"},{"text":"駅は","romaji":"eki wa","meaning":"the station"},{"text":"どこですか","romaji":"doko desu ka","meaning":"where is it?"}]'),
('s-4', 'Ordering at a Cafe', 'おちゃをひとつおねがいします。', 'Ocha o hitotsu onegaishimasu.', 'One green tea, please.', 'Easy',
 'Say "hi-to-tsu" smoothly with a soft "u" at the end.', 'listening', 2500,
 '[0.32,0.62,0.78,0.58,0.46,0.74,0.82,0.56,0.34,0.66,0.84,0.76,0.8,0.68,0.72,0.58,0.38,0.22]',
 '[{"text":"おちゃを","romaji":"ocha o","meaning":"green tea"},{"text":"ひとつ","romaji":"hitotsu","meaning":"one item"},{"text":"おねがいします","romaji":"onegaishimasu","meaning":"please"}]');

INSERT INTO achievements (id, title, description, icon, target, xp_bonus, category) VALUES
('ach-first-lesson', 'First Steps', 'Complete your very first Japanese lesson.', 'sparkles', 1, 20, 'lesson'),
('ach-streak-7', 'Sakura Week', 'Study Japanese for 7 days in a row.', 'flame', 7, 50, 'streak'),
('ach-xp-500', 'Rising Traveler', 'Earn 500 total XP across lessons and practice.', 'trophy', 500, 40, 'xp'),
('ach-writer', 'Brush Apprentice', 'Trace 10 Hiragana characters on the canvas.', 'brush', 10, 35, 'writing'),
('ach-speaker', 'Clear Voice', 'Practice 5 speaking prompts out loud.', 'mic', 5, 35, 'speaking');
