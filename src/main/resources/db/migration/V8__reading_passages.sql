-- V8: Reading Comprehension Passages across JLPT N5-N1 (focus on N3-N1)
-- Uses CREATE TABLE IF NOT EXISTS + INSERT IGNORE for TiDB Cloud safety.

CREATE TABLE IF NOT EXISTS reading_passages (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    title VARCHAR(160) NOT NULL,
    japanese_title VARCHAR(120) NOT NULL,
    jlpt_level VARCHAR(10) NOT NULL,
    estimated_minutes INT NOT NULL DEFAULT 3,
    body_japanese TEXT NOT NULL,
    body_kana TEXT NOT NULL,
    translation TEXT NOT NULL,
    key_vocab_json JSON NOT NULL,
    questions_json JSON NOT NULL,
    INDEX idx_reading_level (jlpt_level)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO reading_passages
(id, title, japanese_title, jlpt_level, estimated_minutes, body_japanese, body_kana, translation, key_vocab_json, questions_json)
VALUES
(
  'rd-n5-1',
  'A Morning at the Station',
  'えきのあさ',
  'N5',
  2,
  'まいあさ七時に起きます。朝ごはんを食べて、八時に電車に乗ります。駅は家の近くにあります。学校まで二十分かかります。',
  'まいあさ しちじに おきます。あさごはんを たべて、はちじに でんしゃに のります。えきは いえの ちかくに あります。がっこうまで にじゅっぷん かかります。',
  'Every morning I wake up at 7 o''clock. I eat breakfast and get on the train at 8 o''clock. The station is near my house. It takes twenty minutes to get to school.',
  '[{"word":"電車","reading":"でんしゃ","meaning":"train"},{"word":"近く","reading":"ちかく","meaning":"nearby"},{"word":"かかります","reading":"かかります","meaning":"it takes (time)"}]',
  '[{"prompt":"How long does it take to get to school?","options":["10 minutes","20 minutes","30 minutes"],"correctIndex":1,"explanation":"学校まで二十分かかります means it takes twenty minutes to reach school."}]'
),
(
  'rd-n4-1',
  'Weekend Trip to Kyoto',
  'きょうとへのりょこう',
  'N4',
  3,
  '来週の土曜日、友達と京都へ旅行に行く予定です。新幹線で行くので、二時間ぐらいで着きます。古いお寺を見たり、おいしい抹茶のアイスを食べたりしたいと思っています。天気がよければ、写真をたくさん撮りたいです。',
  'らいしゅうの どようび、ともだちと きょうとへ りょこうに いく よていです。しんかんせんで いくので、にじかんぐらいで つきます。ふるい おてらを みたり、おいしい まっちゃの あいすを たべたり したいと おもっています。てんきが よければ、しゃしんを たくさん とりたいです。',
  'Next Saturday, I plan to go on a trip to Kyoto with a friend. Since we are going by Shinkansen, we will arrive in about two hours. I want to visit old temples and eat delicious matcha ice cream. If the weather is good, I would like to take lots of photos.',
  '[{"word":"予定","reading":"よてい","meaning":"plan / schedule"},{"word":"着きます","reading":"つきます","meaning":"arrive"},{"word":"お寺","reading":"おてら","meaning":"temple"}]',
  '[{"prompt":"How are they traveling to Kyoto?","options":["By bus","By Shinkansen (bullet train)","By bicycle"],"correctIndex":1,"explanation":"新幹線で行くので tells us they are taking the bullet train (Shinkansen)."},{"prompt":"What do they want to do if the weather is nice?","options":["Go shopping","Visit a museum","Take lots of photos"],"correctIndex":2,"explanation":"天気がよければ、写真をたくさん撮りたいです means if the weather is good, they want to take lots of photos."}]'
),
(
  'rd-n3-1',
  'Building a Daily Habit',
  'まいにちのしゅうかん',
  'N3',
  4,
  '新しい言語を学ぶとき、一度に長時間勉強するよりも、毎日少しずつ続けることが大切だと言われています。たとえば、通勤の電車の中で単語を十個覚えたり、寝る前に短い記事を読んだりするだけでも、数か月後には大きな違いが生まれます。大切なのは、無理をしないで楽しめる方法を見つけることです。',
  'あたらしい げんごを まなぶとき、いちどに ちょうじかん べんきょうするよりも、まいにち すこしずつ つづけることが たいせつだと いわれています。たとえば、つうきんの でんしゃの なかで たんごを じゅっこ おぼえたり、ねるまえに みじかい きじを よんだり するだけでも、すうかげつごには おおきな ちがいが うまれます。たいせつなのは、むりを しないで たのしめる ほうほうを みつけることです。',
  'When learning a new language, it is said that continuing a little each day is more important than studying for long hours all at once. For example, simply memorizing ten words on the commuter train or reading a short article before bed creates a big difference after a few months. What matters most is finding a method you can enjoy without overdoing it.',
  '[{"word":"習慣","reading":"しゅうかん","meaning":"habit"},{"word":"違い","reading":"ちがい","meaning":"difference"},{"word":"無理をする","reading":"むりをする","meaning":"to overdo it"}]',
  '[{"prompt":"According to the passage, what produces a big difference over several months?","options":["Studying 5 hours only on Sundays","Small daily habits like 10 words a day","Avoiding reading articles"],"correctIndex":1,"explanation":"毎日少しずつ続けることが大切 points to consistent small daily habits creating big results."}]'
),
(
  'rd-n3-2',
  'A Small Neighborhood Cafe',
  'まちのちいさなカフェ',
  'N3',
  4,
  '駅の裏にある小さなカフェは、静かで落ち着いた雰囲気のおかげで、最近地元の人たちに人気があります。マスターが毎朝丁寧にコーヒーをいれてくれるので、仕事の前に立ち寄る会社員も少なくありません。日曜日は混むことが多いですが、平日の午後ならゆっくり読書をすることができます。',
  'えきの うらに ある ちいさな かふぇは、しずかで おちついた ふんいきの おかげで、さいきん じもとの ひとたちに にんきが あります。ますたーが まいあさ ていねいに こーひーを いれてくれるので、しごとの まえに たちよる かいしゃいんも すくなくありません。にちようびは こむことが おおいですが、へいじつの ごごなら ゆっくり どくしょを することが できます。',
  'A small cafe behind the station has recently become popular with locals thanks to its quiet, relaxing atmosphere. Because the owner carefully brews coffee every morning, quite a few office workers stop by before work. It is often crowded on Sundays, but on weekday afternoons you can read comfortably at your own pace.',
  '[{"word":"雰囲気","reading":"ふんいき","meaning":"atmosphere"},{"word":"立ち寄る","reading":"たちよる","meaning":"to stop by"},{"word":"平日","reading":"へいじつ","meaning":"weekday"}]',
  '[{"prompt":"When is the best time to read quietly at the cafe?","options":["Sunday mornings","Weekday afternoons","Late Saturday nights"],"correctIndex":1,"explanation":"平日の午後ならゆっくり読書をすることができます states weekday afternoons are best for quiet reading."}]'
),
(
  'rd-n2-1',
  'The Shift Toward Flexible Work',
  'はたらきかたのへんか',
  'N2',
  5,
  '近年、デジタル技術の進展に伴い、多くの企業がリモートワークやフレックスタイム制を導入する傾向にある。通勤時間が短縮される一方、対面でのコミュニケーションが減少し、部署間の連携が取りづらくなるという課題も指摘されている。したがって、業務の効率を維持しつつ、必要に応じて顔を合わせる機会を設けるなど、状況に応じた柔軟な対応が求められている。',
  'きんねん、でじたる ぎじゅつの しんてんに ともない、おおくの きぎょうが りもーとわーくや ふれっくすたいむせいを どうにゅうする けいこうに ある。つうきん じかんが たんしゅくされる いっぽう、たいめんでの こみゅにけーしょんが げんしょうし、ぶしょかんの れんけいが とりづらくなるという かだいも してきされている。したがって、ぎょうむの こうりつを いじしつつ、ひつように おうじて かおを あわせる きかいを もうけるなど、じょうきょうに おうじた じゅうなんな たいおうが もとめられている。',
  'In recent years, with advances in digital technology, many companies tend to adopt remote work and flexible hours. While commuting time is shortened, fewer face-to-face interactions have been pointed out as a challenge that makes cross-team coordination harder. Therefore, flexible responses suited to the situation — such as maintaining efficiency while scheduling in-person opportunities when needed — are being called for.',
  '[{"word":"傾向","reading":"けいこう","meaning":"tendency / trend"},{"word":"連携","reading":"れんけい","meaning":"coordination / collaboration"},{"word":"柔軟な対応","reading":"じゅうなんなたいおう","meaning":"flexible response"}]',
  '[{"prompt":"What drawback of remote work is mentioned in the text?","options":["Higher electricity bills","Harder cross-department coordination","Longer commuting times"],"correctIndex":1,"explanation":"対面でのコミュニケーションが減少し、部署間の連携が取りづらくなる explains coordination between teams can become more difficult."}]'
),
(
  'rd-n1-1',
  'Preserving Craftsmanship in a Digital Era',
  'でんとうぎじゅつのけいしょう',
  'N1',
  6,
  '効率性が極めて重視される現代社会において、長年の経験に裏打ちされた伝統技術は、ともすれば時代の流れに取り残されがちである。しかしながら、手作業ならではの繊細な質感や背景にある哲学は、大量生産の製品では到底代替し得ない価値を持つ。世代や国境にかかわらず、こうした文化の意義を再評価し、次世代へ確実に継承していく枠組みづくりが急務となっている。',
  'こうりつせいが きわめて じゅうしされる げんだい しゃかいに おいて、ながねんの けいけんに うらうちされた でんとう ぎじゅつは、ともすれば じだいの ながれに とりのこされがちである。しかしながら、てさぎょう ならではの せんさいな しつかんや はいけいに ある てつがくは、たいりょう せいさんの せいひんでは とうてい だいたいしえない かちを もつ。せだいや こっきょうに かかわらず、こうした ぶんかの いぎを さいひょうかし、じせだいへ かくじつに けいしょうしていく わくぐみづくりが きゅうむと なっている。',
  'In contemporary society, where efficiency is exceedingly prioritized, traditional craftsmanship backed by years of experience tends to be left behind by the times. Nevertheless, the delicate texture unique to handmade work and the philosophy behind it carry a value that mass-produced goods can scarcely replace. Regardless of generation or borders, re-evaluating the significance of such culture and building frameworks to reliably pass it on to the next generation has become an urgent task.',
  '[{"word":"極めて","reading":"きわめて","meaning":"extremely"},{"word":"裏打ちされる","reading":"うらうちされる","meaning":"to be backed/supported by"},{"word":"代替し得ない","reading":"だいたいしえない","meaning":"cannot be substituted/replaced"},{"word":"急務","reading":"きゅうむ","meaning":"urgent task"}]',
  '[{"prompt":"Why can mass-produced items not replace traditional craftsmanship according to the author?","options":["Mass-produced goods are illegal","Handmade craft carries unique texture and philosophy","Young people refuse to buy factories goods"],"correctIndex":1,"explanation":"手作業ならではの繊細な質感や背景にある哲学...代替し得ない価値を持つ states the handmade texture and underlying philosophy are irreplaceable."},{"prompt":"What is described as an urgent task?","options":["Banning digital technology","Building frameworks to pass cultural crafts to the next generation","Increasing factory output"],"correctIndex":1,"explanation":"次世代へ確実に継承していく枠組みづくりが急務となっている explicitly names this as urgent."}]'
);
