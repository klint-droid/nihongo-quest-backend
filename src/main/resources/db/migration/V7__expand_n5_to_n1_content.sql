-- V7: Expand JLPT N5-N1 Vocabulary, Grammar, Kanji, Speaking, and Lesson Exercises
-- Uses INSERT IGNORE for idempotency and TiDB Cloud compatibility.

-- 1. Extra exercises for the second starter lessons in N4-N1
INSERT IGNORE INTO exercises (id, lesson_id, order_index, kind, prompt, japanese_prompt, romaji_hint, audio_hint, explanation) VALUES
('ex-n4-102-1', 'lesson-n4-102', 1, 'multiple_choice', 'Which word means "experience"?', '経験', 'keiken', NULL, '経験 (けいけん) means personal experience gained over time.'),
('ex-n3-102-1', 'lesson-n3-102', 1, 'multiple_choice', 'Which connector means "therefore / because of that"?', 'そのため', 'sono tame', NULL, 'そのため formally connects a reason to its consequence.'),
('ex-n2-102-1', 'lesson-n2-102', 1, 'multiple_choice', 'What nuance does 〜一方 (いっぽう) express?', '一方', 'ippou', NULL, '一方 (いっぽう) contrasts two sides: "on the other hand / while".'),
('ex-n1-102-1', 'lesson-n1-102', 1, 'multiple_choice', 'Which word best matches 極めて (きわめて)?', '極めて', 'kiwamete', NULL, '極めて means "extremely" or "exceedingly" in formal Japanese.');

INSERT IGNORE INTO exercise_options (id, exercise_id, order_index, label, sublabel, is_correct) VALUES
('opt-n4-102-1a', 'ex-n4-102-1', 1, 'Experience', 'けいけん', 1),
('opt-n4-102-1b', 'ex-n4-102-1', 2, 'Ticket', 'きっぷ', 0),
('opt-n4-102-1c', 'ex-n4-102-1', 3, 'Reservation', 'よやく', 0),
('opt-n3-102-1a', 'ex-n3-102-1', 1, 'そのため', 'Therefore / As a result', 1),
('opt-n3-102-1b', 'ex-n3-102-1', 2, 'たとえば', 'For example', 0),
('opt-n3-102-1c', 'ex-n3-102-1', 3, 'たしかに', 'Certainly', 0),
('opt-n2-102-1a', 'ex-n2-102-1', 1, 'On the other hand', 'contrast', 1),
('opt-n2-102-1b', 'ex-n2-102-1', 2, 'Immediately after', 'sequence', 0),
('opt-n2-102-1c', 'ex-n2-102-1', 3, 'By chance', 'coincidence', 0),
('opt-n1-102-1a', 'ex-n1-102-1', 1, 'Extremely', 'formal adverb', 1),
('opt-n1-102-1b', 'ex-n1-102-1', 2, 'Barely', 'minimal degree', 0),
('opt-n1-102-1c', 'ex-n1-102-1', 3, 'Temporarily', 'short term', 0);

-- 2. Expand Vocabulary across N5-N1 (+30 essential words)
INSERT IGNORE INTO phrases (id, lesson_id, japanese, furigana, romaji, english, category, example_sentence, example_translation, notes, jlpt_level) VALUES
-- N5
('v-n5-9', NULL, 'でんしゃ', '電車', 'densha', 'Train', 'Travel', '電車で学校へ行きます。', 'I go to school by train.', 'Essential daily transit word.', 'N5'),
('v-n5-10', NULL, 'えき', '駅', 'eki', 'Station', 'Travel', '駅はあそこです。', 'The station is over there.', 'Pairs with 〜駅 for station names.', 'N5'),
('v-n5-11', NULL, 'たべる', '食べる', 'taberu', 'To eat', 'Verbs', '朝ごはんを食べます。', 'I eat breakfast.', 'Ru-verb (ichidan verb).', 'N5'),
('v-n5-12', NULL, 'のむ', '飲む', 'nomu', 'To drink', 'Verbs', '水を飲みます。', 'I drink water.', 'U-verb (godan verb).', 'N5'),
('v-n5-13', NULL, 'きょう', '今日', 'kyou', 'Today', 'Time', '今日はいい天気ですね。', 'Today is nice weather, isn''t it?', 'Common everyday time expression.', 'N5'),
('v-n5-14', NULL, 'あした', '明日', 'ashita', 'Tomorrow', 'Time', '明日会いましょう。', 'Let''s meet tomorrow.', 'Polite form is あす (asu).', 'N5'),
-- N4
('v-n4-4', 'lesson-n4-102', 'よやく', '予約', 'yoyaku', 'Reservation', 'Travel', 'ホテルを予約しました。', 'I reserved a hotel.', 'Use with する for "to book".', 'N4'),
('v-n4-5', 'lesson-n4-102', 'あんない', '案内', 'annai', 'Guidance / Showing around', 'Daily Life', '町を案内してもらいました。', 'They showed me around town.', 'Common in polite hospitality.', 'N4'),
('v-n4-6', NULL, 'じゅんび', '準備', 'junbi', 'Preparation', 'Daily Life', '旅行の準備をしています。', 'I am preparing for the trip.', 'Essential everyday noun/verb.', 'N4'),
('v-n4-7', NULL, 'しょうかい', '紹介', 'shoukai', 'Introduction', 'People', '友達を紹介します。', 'I will introduce my friend.', 'Used when introducing people or places.', 'N4'),
('v-n4-8', NULL, 'れんらく', '連絡', 'renraku', 'Contact / Message', 'Communication', 'あとで連絡します。', 'I will contact you later.', 'Very frequent in texts and work.', 'N4'),
('v-n4-9', NULL, 'せつめい', '説明', 'setsumei', 'Explanation', 'Study', 'もう一度説明してください。', 'Please explain it one more time.', 'Useful classroom and office phrase.', 'N4'),
-- N3
('v-n3-3', 'lesson-n3-102', 'かんそう', '感想', 'kansou', 'Impression / Thoughts', 'Conversation', '映画の感想を話しました。', 'We talked about our impressions of the movie.', 'Great for giving feedback politely.', 'N3'),
('v-n3-4', 'lesson-n3-102', 'かいけつ', '解決', 'kaiketsu', 'Resolution / Solution', 'Daily Life', '問題が無事に解決しました。', 'The problem was safely resolved.', 'Pairs with する for "to solve".', 'N3'),
('v-n3-5', NULL, 'せいかく', '性格', 'seikaku', 'Personality', 'People', '彼は明るい性格です。', 'He has a cheerful personality.', 'Don''t confuse with 正確 (accurate).', 'N3'),
('v-n3-6', NULL, 'ちがい', '違い', 'chigai', 'Difference', 'Conversation', 'この二つの違いがわかりますか。', 'Do you understand the difference between these two?', 'Derived from the verb 違う.', 'N3'),
('v-n3-7', NULL, 'えいきょう', '影響', 'eikyou', 'Influence / Impact', 'News', '天気が予定に影響しました。', 'The weather affected our plans.', 'Often followed by を与える or を受ける.', 'N3'),
('v-n3-8', NULL, 'たいせつ', '大切', 'taisetsu', 'Important / Precious', 'Conversation', '健康はとても大切です。', 'Health is very important.', 'Na-adjective.', 'N3'),
-- N2
('v-n2-3', 'lesson-n2-102', 'ていあん', '提案', 'teian', 'Proposal / Suggestion', 'Business', '新しい企画を提案します。', 'I will propose a new project.', 'Common in workplace discussions.', 'N2'),
('v-n2-4', 'lesson-n2-102', 'かくにん', '確認', 'kakunin', 'Confirmation / Check', 'Business', '資料をご確認いただけますか。', 'Could you please review the document?', 'Core N2 office vocabulary.', 'N2'),
('v-n2-5', NULL, 'けいこう', '傾向', 'keikou', 'Tendency / Trend', 'News', '最近はリモートワークの傾向がある。', 'Recently there is a trend toward remote work.', 'Common in news and reports.', 'N2'),
('v-n2-6', NULL, 'たいおう', '対応', 'taiou', 'Handling / Response', 'Business', '早急に対応いたします。', 'We will respond promptly.', 'Standard customer/business term.', 'N2'),
('v-n2-7', NULL, 'じょうきょう', '状況', 'joukyou', 'Situation / Conditions', 'Formal', '現在の状況を報告します。', 'I will report the current situation.', 'Broadly used in news and meetings.', 'N2'),
('v-n2-8', NULL, 'はいりょ', '配慮', 'hairyo', 'Consideration / Care', 'Formal', 'ご配慮ありがとうございます。', 'Thank you for your thoughtful consideration.', 'Elevated polite expression.', 'N2'),
-- N1
('v-n1-3', 'lesson-n1-102', 'だとう', '妥当', 'datou', 'Valid / Appropriate', 'Formal', 'その判断は妥当だと思われる。', 'That judgment seems reasonable.', 'Common in editorials and debates.', 'N1'),
('v-n1-4', 'lesson-n1-102', 'けんちょ', '顕著', 'kencho', 'Remarkable / Pronounced', 'Formal', '都市部で変化が顕著だ。', 'The change is pronounced in urban areas.', 'Often appears in academic reports.', 'N1'),
('v-n1-5', NULL, 'はいけい', '背景', 'haikei', 'Background / Context', 'Formal', 'その問題の背景を探る。', 'We examine the background of the issue.', 'Used literally and figuratively.', 'N1'),
('v-n1-6', NULL, 'きはん', '規範', 'kihan', 'Norm / Standard', 'Formal', '社会の規範に従う。', 'To follow social norms.', 'Formal written register.', 'N1'),
('v-n1-7', NULL, 'すいこう', '遂行', 'suikou', 'Execution / Carrying out', 'Business', '任務を確実に遂行する。', 'Carry out the mission reliably.', 'Used in formal announcements.', 'N1'),
('v-n1-8', NULL, 'そうご', '相互', 'sougo', 'Mutual / Reciprocal', 'Formal', '相互理解を深める。', 'Deepen mutual understanding.', 'Common prefix in formal compounds.', 'N1');

-- 3. Expand Grammar across N5-N1 (+15 core patterns)
INSERT IGNORE INTO grammar_points (id, pattern, title, level, summary, explanation, examples_json) VALUES
-- N5
('g-n5-4', '〜たいです', 'Want To Do Something', 'N5', 'Express what you want to do.', 'Replace ます with たいです to state your own desires politely.', '[{"japanese":"日本へ行きたいです。","romaji":"Nihon e ikitai desu.","english":"I want to go to Japan."},{"japanese":"ラーメンを食べたいです。","romaji":"Raamen o tabetai desu.","english":"I want to eat ramen."}]'),
('g-n5-5', '〜から', 'Because / Reason', 'N5', 'Give a simple reason in conversation.', 'Place から directly after the reason clause to explain why.', '[{"japanese":"今日は暑いから、水を飲みます。","romaji":"Kyou wa atsui kara, mizu o nomimasu.","english":"Because it is hot today, I will drink water."}]'),
('g-n5-6', '〜ませんか', 'Polite Invitation', 'N5', 'Invite someone to do something together.', 'Negative polite verb + か politely means "Won''t you ~?" or "Shall we ~?".', '[{"japanese":"一緒にお茶を飲みませんか。","romaji":"Issho ni ocha o nomimasen ka.","english":"Would you like to drink tea together?"}]'),
-- N4
('g-n4-2', '〜たことがある', 'Past Experience', 'N4', 'Say you have done something before.', 'Attach ことがある to the past short form (た-form) of a verb.', '[{"japanese":"京都に行ったことがあります。","romaji":"Kyouto ni itta koto ga arimasu.","english":"I have been to Kyoto before."}]'),
('g-n4-3', '〜なければならない', 'Must / Have To', 'N4', 'Express obligation or necessity.', 'Take the ない-form, drop い, and add ければならない (or polite なりません).', '[{"japanese":"明日早く起きなければなりません。","romaji":"Ashita hayaku okinakereba narimasen.","english":"I have to wake up early tomorrow."}]'),
('g-n4-4', '〜ながら', 'While Doing', 'N4', 'Describe two actions happening at the same time.', 'Attach ながら to the verb stem. The main action goes at the end.', '[{"japanese":"音楽を聞きながら勉強します。","romaji":"Ongaku o kikinagara benkyou shimasu.","english":"I study while listening to music."}]'),
-- N3
('g-n3-2', '〜ようにする', 'Make an Effort To', 'N3', 'Express building a habit or trying consistently.', 'Attach ようにする to dictionary-form or ない-form verbs.', '[{"japanese":"毎日漢字を練習するようにしています。","romaji":"Mainichi kanji o renshuu suru you ni shite imasu.","english":"I make an effort to practice kanji every day."}]'),
('g-n3-3', '〜おかげで', 'Thanks To', 'N3', 'Credit a positive result to someone or something.', 'Use おかげで for positive outcomes (compare with せいで for negative ones).', '[{"japanese":"先生のおかげで合格できました。","romaji":"Sensei no okage de goukaku dekimashita.","english":"Thanks to my teacher, I was able to pass."}]'),
('g-n3-4', '〜ばいい', 'Should / It Is Good If', 'N3', 'Give practical advice or suggestions.', 'Use the conditional ば-form followed by いい to suggest a good course of action.', '[{"japanese":"わからなければ、聞いてください。","romaji":"Wakara nakereba, kiite kudasai.","english":"If you don''t understand, please ask."}]'),
-- N2
('g-n2-2', '〜にあたって', 'On the Occasion Of', 'N2', 'Mark an important start or milestone formally.', 'Common in speeches, announcements, and formal emails when beginning something new.', '[{"japanese":"開始にあたって、いくつか注意点があります。","romaji":"Kaishi ni atatte, ikutsuka chuuiten ga arimasu.","english":"As we begin, there are several points to note."}]'),
('g-n2-3', '〜ざるを得ない', 'Cannot Help But / Forced To', 'N2', 'Say you have no choice but to do something.', 'Attach ざるを得ない to the ない-stem (する becomes せざるを得ない).', '[{"japanese":"天候が悪いため、中止せざるを得なかった。","romaji":"Tenkou ga warui tame, chuushi sezaru o enakatta.","english":"Due to bad weather, we had no choice but to cancel."}]'),
('g-n2-4', '〜に際して', 'Upon / At the Time Of', 'N2', 'Formal phrasing for special occasions or events.', 'Appears frequently in instructions, business correspondence, and ceremonies.', '[{"japanese":"ご契約に際して、身分証をご提示ください。","romaji":"Gokeiyaku ni saishite, mibunshou o go-teiji kudasai.","english":"Please present ID when entering into the contract."}]'),
-- N1
('g-n1-2', '〜をもって', 'By Means Of / As Of', 'N1', 'Indicate a formal method, date, or conclusion.', 'Used in official notices, speeches, and legal or business writing.', '[{"japanese":"本日をもって受付を終了いたします。","romaji":"Honjitsu o motte uketsuke o shuuryou itashimasu.","english":"Applications close as of today."}]'),
('g-n1-3', '〜ずにはおかない', 'Inevitably / Cannot Fail To', 'N1', 'State that something inevitably causes a strong reaction.', 'Follows negative verb stems (する → せずにはおかない) in literary/formal prose.', '[{"japanese":"そのスピーチは聴衆を感動させずにはおかなかった。","romaji":"Sono supiichi wa choushuu o kandou sasezu ni wa okanakatta.","english":"That speech could not help but move the audience."}]'),
('g-n1-4', '〜ならではの', 'Unique To / Only Possible With', 'N1', 'Praise a quality unique to a person, place, or brand.', 'Follows a noun to highlight something exclusively characteristic of it.', '[{"japanese":"京都ならではの静かな雰囲気を楽しんだ。","romaji":"Kyouto naradewa no shizuka na fun''iki o tanoshinda.","english":"I enjoyed the quiet atmosphere unique to Kyoto."}]');

-- 4. Expand Kanji bank across N5-N1 (+40 core kanji; 52 total)
INSERT IGNORE INTO kanji_characters (id, `character`, onyomi, kunyomi, meaning, stroke_count, jlpt_level, example_word, example_reading, example_meaning) VALUES
-- N5 (+8)
('kj-n5-4', '山', 'サン', 'やま', 'Mountain', 3, 'N5', '富士山', 'ふじさん', 'Mt. Fuji'),
('kj-n5-5', '川', 'セン', 'かわ', 'River', 3, 'N5', '川岸', 'かわぎし', 'Riverbank'),
('kj-n5-6', '人', 'ジン, ニン', 'ひと', 'Person', 2, 'N5', '日本人', 'にほんじん', 'Japanese person'),
('kj-n5-7', '火', 'カ', 'ひ', 'Fire', 4, 'N5', '火曜日', 'かようび', 'Tuesday'),
('kj-n5-8', '木', 'モク, ボク', 'き', 'Tree / Wood', 4, 'N5', '木曜日', 'もくようび', 'Thursday'),
('kj-n5-9', '本', 'ホン', 'もと', 'Book / Origin', 5, 'N5', '本屋', 'ほんや', 'Bookstore'),
('kj-n5-10', '食', 'ショク', 'た.べる', 'Eat / Food', 9, 'N5', '食事', 'しょくじ', 'Meal'),
('kj-n5-11', '行', 'コウ, ギョウ', 'い.く', 'Go', 6, 'N5', '銀行', 'ぎんこう', 'Bank'),
-- N4 (+8)
('kj-n4-4', '会', 'カイ', 'あ.う', 'Meet / Association', 6, 'N4', '会話', 'かいわ', 'Conversation'),
('kj-n4-5', '待', 'タイ', 'ま.つ', 'Wait', 9, 'N4', '待合室', 'まちあいしつ', 'Waiting room'),
('kj-n4-6', '帰', 'キ', 'かえ.る', 'Return home', 10, 'N4', '帰国', 'きこく', 'Return to home country'),
('kj-n4-7', '働', 'ドウ', 'はたら.く', 'Work', 13, 'N4', '労働', 'ろうどう', 'Labor'),
('kj-n4-8', '始', 'シ', 'はじ.める', 'Begin', 8, 'N4', '開始', 'かいし', 'Start'),
('kj-n4-9', '終', 'シュウ', 'お.わる', 'End', 11, 'N4', '終了', 'しゅうりょう', 'Completion'),
('kj-n4-10', '教', 'キョウ', 'おし.える', 'Teach', 11, 'N4', '教室', 'きょうしつ', 'Classroom'),
('kj-n4-11', '使', 'シ', 'つか.う', 'Use', 8, 'N4', '使用', 'しよう', 'Usage'),
-- N3 (+8)
('kj-n3-3', '解', 'カイ', 'と.く', 'Solve / Understand', 13, 'N3', '解決', 'かいけつ', 'Solution'),
('kj-n3-4', '決', 'ケツ', 'き.める', 'Decide', 7, 'N3', '決定', 'けってい', 'Decision'),
('kj-n3-5', '信', 'シン', NULL, 'Trust / Believe', 9, 'N3', '自信', 'じしん', 'Self-confidence'),
('kj-n3-6', '感', 'カン', NULL, 'Feel / Emotion', 13, 'N3', '感想', 'かんそう', 'Impression'),
('kj-n3-7', '違', 'イ', 'ちが.う', 'Differ', 13, 'N3', '間違い', 'まちがい', 'Mistake'),
('kj-n3-8', '続', 'ゾク', 'つづ.く', 'Continue', 13, 'N3', '連続', 'れんぞく', 'Continuous'),
('kj-n3-9', '責', 'セキ', 'せ.める', 'Responsibility / Blame', 11, 'N3', '責任', 'せきにん', 'Responsibility'),
('kj-n3-10', '情', 'ジョウ', 'なさ.け', 'Feeling / Information', 11, 'N3', '情報', 'じょうほう', 'Information'),
-- N2 (+8)
('kj-n2-3', '提', 'テイ', 'さ.げる', 'Propose / Submit', 12, 'N2', '提案', 'ていあん', 'Proposal'),
('kj-n2-4', '確', 'カク', 'たし.か', 'Certain / Confirm', 15, 'N2', '確認', 'かくにん', 'Confirmation'),
('kj-n2-5', '傾', 'ケイ', 'かたむ.く', 'Lean / Trend', 13, 'N2', '傾向', 'けいこう', 'Tendency'),
('kj-n2-6', '状', 'ジョウ', NULL, 'Condition / Form', 7, 'N2', '状況', 'じょうきょう', 'Situation'),
('kj-n2-7', '慮', 'リョ', NULL, 'Consider / Care', 15, 'N2', '配慮', 'はいりょ', 'Consideration'),
('kj-n2-8', '導', 'ドウ', 'みちび.く', 'Guide / Lead', 15, 'N2', '指導', 'しどう', 'Guidance'),
('kj-n2-9', '評', 'ヒョウ', NULL, 'Evaluate / Rate', 12, 'N2', '評価', 'ひょうか', 'Evaluation'),
('kj-n2-10', '基', 'キ', 'もと', 'Basis / Foundation', 11, 'N2', '基本', 'きほん', 'Basics'),
-- N1 (+8)
('kj-n1-3', '妥', 'ダ', NULL, 'Gentle / Valid', 7, 'N1', '妥当', 'だとう', 'Appropriate'),
('kj-n1-4', '顕', 'ケン', NULL, 'Appear / Manifest', 18, 'N1', '顕著', 'けんちょ', 'Pronounced'),
('kj-n1-5', '範', 'ハン', NULL, 'Pattern / Example', 15, 'N1', '範囲', 'はんい', 'Range / Scope'),
('kj-n1-6', '遂', 'スイ', 'と.げる', 'Accomplish', 12, 'N1', '遂行', 'すいこう', 'Execution'),
('kj-n1-7', '互', 'ゴ', 'たが.い', 'Mutual', 4, 'N1', '相互', 'そうご', 'Reciprocal'),
('kj-n1-8', '撤', 'テツ', NULL, 'Withdraw / Remove', 15, 'N1', '撤回', 'てっかい', 'Retraction'),
('kj-n1-9', '醸', 'ジョウ', 'かも.す', 'Brew / Foster', 20, 'N1', '醸成', 'じょうせい', 'Cultivation'),
('kj-n1-10', '網', 'モウ', 'あみ', 'Net / Network', 14, 'N1', '網羅', 'もうら', 'Comprehensive coverage');

-- 5. Add N4-N1 Speaking Studio prompts (+8 phrases)
INSERT IGNORE INTO speaking_prompts
(id, title, japanese, romaji, english, difficulty, tip, category, target_duration_ms, reference_wave_json, chunks_json, jlpt_level)
VALUES
('s-n4-1', 'Asking Permission', 'ここに座ってもいいですか。', 'Koko ni suwatte mo ii desu ka.', 'May I sit here?', 'Easy',
 'Connect "suwatte mo" smoothly without breaking the rhythm.', 'pronunciation', 2100,
 '[0.3,0.58,0.74,0.62,0.54,0.78,0.82,0.66,0.58,0.72,0.8,0.64,0.48,0.34,0.24,0.18,0.18,0.18]',
 '[{"text":"ここに","romaji":"koko ni","meaning":"here"},{"text":"座っても","romaji":"suwatte mo","meaning":"even if I sit"},{"text":"いいですか","romaji":"ii desu ka","meaning":"is it okay?"}]', 'N4'),

('s-n4-2', 'Making Plans', '週末に映画を見に行く予定です。', 'Shuumatsu ni eiga o mi ni iku yotei desu.', 'I plan to go watch a movie this weekend.', 'Easy',
 'Keep the long "uu" in shuumatsu clear and even.', 'pronunciation', 2600,
 '[0.34,0.64,0.78,0.7,0.52,0.74,0.82,0.6,0.52,0.68,0.78,0.72,0.62,0.54,0.42,0.28,0.2,0.18]',
 '[{"text":"週末に","romaji":"shuumatsu ni","meaning":"on the weekend"},{"text":"映画を見に行く","romaji":"eiga o mi ni iku","meaning":"go watch a movie"},{"text":"予定です","romaji":"yotei desu","meaning":"I plan to"}]', 'N4'),

('s-n3-1', 'Sharing an Opinion', '毎日少しずつ続けることが大切だと思います。', 'Mainichi sukoshi zutsu tsuzukeru koto ga taisetsu da to omoimasu.', 'I think continuing a little every day is important.', 'Medium',
 'Pause briefly after "koto ga" so the sentence feels natural.', 'pronunciation', 3300,
 '[0.3,0.62,0.74,0.64,0.5,0.72,0.82,0.68,0.38,0.64,0.8,0.76,0.66,0.72,0.8,0.64,0.44,0.26]',
 '[{"text":"毎日","romaji":"mainichi","meaning":"every day"},{"text":"少しずつ","romaji":"sukoshi zutsu","meaning":"little by little"},{"text":"続けることが","romaji":"tsuzukeru koto ga","meaning":"continuing"},{"text":"大切だと思います","romaji":"taisetsu da to omoimasu","meaning":"I think is important"}]', 'N3'),

('s-n3-2', 'Thanks to Someone', '先生のおかげで、よくわかるようになりました。', 'Sensei no okage de, yoku wakaru you ni narimashita.', 'Thanks to my teacher, I came to understand well.', 'Medium',
 'Lift your tone slightly on "okage de" to show gratitude.', 'listening', 3000,
 '[0.32,0.6,0.76,0.68,0.78,0.82,0.6,0.28,0.54,0.72,0.8,0.68,0.62,0.74,0.68,0.46,0.28,0.18]',
 '[{"text":"先生のおかげで","romaji":"sensei no okage de","meaning":"thanks to my teacher"},{"text":"よくわかるように","romaji":"yoku wakaru you ni","meaning":"to understand well"},{"text":"なりました","romaji":"narimashita","meaning":"became / came to"}]', 'N3'),

('s-n2-1', 'Business Confirmation', '資料をご確認のうえ、ご連絡いただけますでしょうか。', 'Shiryou o go-kakunin no ue, go-renraku itadakemasu deshou ka.', 'Could you please review the document and contact us?', 'Hard',
 'Maintain a steady, calm polite cadence through the entire phrase.', 'pronunciation', 3500,
 '[0.32,0.62,0.74,0.66,0.78,0.82,0.66,0.56,0.26,0.54,0.72,0.8,0.72,0.64,0.76,0.66,0.42,0.22]',
 '[{"text":"資料をご確認のうえ","romaji":"shiryou o go-kakunin no ue","meaning":"after reviewing the document"},{"text":"ご連絡","romaji":"go-renraku","meaning":"contact"},{"text":"いただけますでしょうか","romaji":"itadakemasu deshou ka","meaning":"could you please"}]', 'N2'),

('s-n2-2', 'Humble Reply', 'ご提案ありがとうございます。早急に対応いたします。', 'Go-teian arigatou gozaimasu. Sakkyuu ni taiou itashimasu.', 'Thank you for your proposal. We will handle it promptly.', 'Hard',
 'Pronounce the double "k" in "sakkyuu" cleanly with a brief catch.', 'listening', 3400,
 '[0.3,0.6,0.76,0.68,0.78,0.84,0.62,0.34,0.2,0.56,0.74,0.82,0.68,0.76,0.7,0.52,0.3,0.18]',
 '[{"text":"ご提案","romaji":"go-teian","meaning":"your proposal"},{"text":"ありがとうございます","romaji":"arigatou gozaimasu","meaning":"thank you"},{"text":"早急に対応いたします","romaji":"sakkyuu ni taiou itashimasu","meaning":"we will respond promptly"}]', 'N2'),

('s-n1-1', 'Formal Notice', '経験の有無にかかわらず、どなたでもご応募いただけます。', 'Keiken no umu ni kakawarazu, donata demo go-oubo itadakemasu.', 'Anyone may apply regardless of prior experience.', 'Hard',
 'Articulate "kakawarazu" evenly — avoid rushing the middle syllables.', 'pronunciation', 3600,
 '[0.32,0.64,0.76,0.66,0.58,0.78,0.82,0.68,0.52,0.24,0.58,0.74,0.8,0.72,0.68,0.58,0.38,0.2]',
 '[{"text":"経験の有無にかかわらず","romaji":"keiken no umu ni kakawarazu","meaning":"regardless of experience"},{"text":"どなたでも","romaji":"donata demo","meaning":"anyone"},{"text":"ご応募いただけます","romaji":"go-oubo itadakemasu","meaning":"may apply"}]', 'N1'),

('s-n1-2', 'Academic Observation', 'この結果は、相互理解が極めて重要であることを示している。', 'Kono kekka wa, sougo rikai ga kiwamete juuyou de aru koto o shimeshite iru.', 'This result shows that mutual understanding is extremely important.', 'Hard',
 'Give natural emphasis to "kiwamete juuyou" as the core message.', 'listening', 3900,
 '[0.3,0.58,0.74,0.64,0.26,0.6,0.76,0.7,0.82,0.86,0.7,0.62,0.74,0.68,0.56,0.44,0.28,0.18]',
 '[{"text":"この結果は","romaji":"kono kekka wa","meaning":"this result"},{"text":"相互理解が","romaji":"sougo rikai ga","meaning":"mutual understanding"},{"text":"極めて重要であることを","romaji":"kiwamete juuyou de aru koto o","meaning":"that it is extremely important"},{"text":"示している","romaji":"shimeshite iru","meaning":"demonstrates"}]', 'N1');
