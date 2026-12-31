-- V5: Expand Speaking Studio with 12 more essential beginner Japanese phrases (16 total)

INSERT IGNORE INTO speaking_prompts
(id, title, japanese, romaji, english, difficulty, tip, category, target_duration_ms, reference_wave_json, chunks_json)
VALUES
('s-5', 'Daytime Greeting', 'こんにちは！', 'Konnichiwa!', 'Hello / Good afternoon!', 'Beginner',
 'Hold the double "n" slightly — pronounce it as "kon-ni-chi-wa".', 'pronunciation', 1200,
 '[0.32,0.68,0.74,0.52,0.82,0.78,0.66,0.58,0.76,0.84,0.7,0.52,0.34,0.2,0.18,0.18,0.18,0.18]',
 '[{"text":"こんにちは","romaji":"konnichiwa","meaning":"hello / good afternoon"}]'),

('s-6', 'Evening Greeting', 'こんばんは。', 'Konbanwa.', 'Good evening.', 'Beginner',
 'The final は is pronounced "wa", just like in こんにちは.', 'pronunciation', 1200,
 '[0.3,0.66,0.78,0.56,0.8,0.72,0.62,0.74,0.82,0.6,0.36,0.22,0.18,0.18,0.18,0.18,0.18,0.18]',
 '[{"text":"こんばんは","romaji":"konbanwa","meaning":"good evening"}]'),

('s-7', 'Good Night', 'おやすみなさい。', 'Oyasumi nasai.', 'Good night. (polite)', 'Beginner',
 'Say each vowel smoothly with a calm, relaxing falling tone at the end.', 'pronunciation', 1600,
 '[0.28,0.54,0.72,0.64,0.58,0.74,0.68,0.4,0.56,0.76,0.82,0.68,0.54,0.44,0.3,0.2,0.18,0.18]',
 '[{"text":"おやすみ","romaji":"oyasumi","meaning":"good night (casual)"},{"text":"なさい","romaji":"nasai","meaning":"polite ending"}]'),

('s-8', 'Nice to Meet You', 'はじめまして。よろしくおねがいします。', 'Hajimemashite. Yoroshiku onegaishimasu.', 'Nice to meet you. Please treat me kindly.', 'Easy',
 'Pause briefly after はじめまして — the "u" in yoroshiku is very soft.', 'pronunciation', 2900,
 '[0.34,0.62,0.78,0.66,0.54,0.76,0.62,0.2,0.48,0.7,0.82,0.6,0.5,0.72,0.84,0.76,0.62,0.34]',
 '[{"text":"はじめまして","romaji":"hajimemashite","meaning":"nice to meet you"},{"text":"よろしく","romaji":"yoroshiku","meaning":"kindly / best regards"},{"text":"おねがいします","romaji":"onegaishimasu","meaning":"please"}]'),

('s-9', 'Introducing Yourself', 'わたしは がくせいです。', 'Watashi wa gakusei desu.', 'I am a student.', 'Beginner',
 'Soften the "u" in "gaku" and "desu" so it sounds natural.', 'pronunciation', 1900,
 '[0.32,0.58,0.74,0.68,0.52,0.36,0.62,0.8,0.66,0.78,0.72,0.58,0.68,0.74,0.48,0.28,0.2,0.18]',
 '[{"text":"わたしは","romaji":"watashi wa","meaning":"as for me"},{"text":"がくせい","romaji":"gakusei","meaning":"student"},{"text":"です","romaji":"desu","meaning":"am / is"}]'),

('s-10', 'Before Eating', 'いただきます！', 'Itadakimasu!', 'Thank you for the meal!', 'Beginner',
 'Keep the "u" at the end nearly silent — "itadakimas".', 'pronunciation', 1350,
 '[0.3,0.62,0.78,0.68,0.84,0.72,0.64,0.78,0.86,0.68,0.46,0.24,0.18,0.18,0.18,0.18,0.18,0.18]',
 '[{"text":"いただきます","romaji":"itadakimasu","meaning":"before eating"}]'),

('s-11', 'After Eating', 'ごちそうさまでした。', 'Gochisousama deshita.', 'Thank you for the delicious meal.', 'Easy',
 'Hold the long "ou" in ちそう slightly longer than a single beat.', 'pronunciation', 2000,
 '[0.34,0.64,0.76,0.84,0.78,0.6,0.72,0.82,0.68,0.54,0.32,0.62,0.76,0.66,0.48,0.3,0.2,0.18]',
 '[{"text":"ごちそうさま","romaji":"gochisousama","meaning":"it was a feast"},{"text":"でした","romaji":"deshita","meaning":"was (polite)"}]'),

('s-12', 'Asking the Price', 'これは いくらですか？', 'Kore wa ikura desu ka?', 'How much is this?', 'Beginner',
 'Raise your voice slightly on か at the end to sound friendly and inquisitive.', 'listening', 1900,
 '[0.32,0.6,0.74,0.64,0.32,0.58,0.76,0.82,0.68,0.54,0.64,0.72,0.62,0.7,0.86,0.56,0.26,0.18]',
 '[{"text":"これは","romaji":"kore wa","meaning":"this"},{"text":"いくら","romaji":"ikura","meaning":"how much"},{"text":"ですか","romaji":"desu ka","meaning":"is it?"}]'),

('s-13', 'Asking for Water', 'みずを おねがいします。', 'Mizu o onegaishimasu.', 'Water, please.', 'Beginner',
 'Pronounce を clearly as "o" (not "wo") in modern everyday Japanese.', 'listening', 2000,
 '[0.3,0.66,0.74,0.56,0.34,0.58,0.76,0.82,0.72,0.68,0.84,0.78,0.64,0.54,0.36,0.22,0.18,0.18]',
 '[{"text":"みずを","romaji":"mizu o","meaning":"water"},{"text":"おねがいします","romaji":"onegaishimasu","meaning":"please"}]'),

('s-14', 'Asking for the Bill', 'おかいけい おねがいします。', 'Okaikei onegaishimasu.', 'The check, please.', 'Easy',
 'Pronounce "kei" as a smooth long "e" sound (ke-e).', 'listening', 2200,
 '[0.32,0.62,0.78,0.72,0.8,0.64,0.28,0.56,0.72,0.82,0.74,0.68,0.84,0.76,0.62,0.44,0.26,0.18]',
 '[{"text":"おかいけい","romaji":"okaikei","meaning":"the bill / check"},{"text":"おねがいします","romaji":"onegaishimasu","meaning":"please"}]'),

('s-15', 'I Understand', 'はい、わかりました。', 'Hai, wakarimashita.', 'Yes, I understand.', 'Beginner',
 'Give a tiny beat after はい and keep the "i" in "shita" soft.', 'pronunciation', 1800,
 '[0.42,0.8,0.54,0.18,0.52,0.72,0.82,0.68,0.76,0.64,0.58,0.72,0.6,0.44,0.28,0.18,0.18,0.18]',
 '[{"text":"はい","romaji":"hai","meaning":"yes"},{"text":"わかりました","romaji":"wakarimashita","meaning":"understood"}]'),

('s-16', 'Asking Someone to Repeat', 'もういちど おねがいします。', 'Mou ichido onegaishimasu.', 'One more time, please.', 'Medium',
 'Hold the "ou" in もう for two beats — it makes your Japanese sound much smoother!', 'listening', 2400,
 '[0.36,0.76,0.84,0.64,0.46,0.68,0.78,0.58,0.28,0.58,0.74,0.82,0.72,0.78,0.68,0.54,0.34,0.2]',
 '[{"text":"もう","romaji":"mou","meaning":"more"},{"text":"いちど","romaji":"ichido","meaning":"one time"},{"text":"おねがいします","romaji":"onegaishimasu","meaning":"please"}]');
