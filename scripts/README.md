# Bulk JLPT Open-Data Import Scripts

Use `import_jlpt_data.py` (Python 3 standard library only — zero pip packages required) to generate **idempotent, TiDB-safe Flyway SQL migrations** (`INSERT IGNORE`) and grow Nihongo Quest's vocabulary and kanji banks into the hundreds or thousands.

## 1. Fetch real JLPT N5–N1 Kanji from `kanjiapi.dev` (free, no API key)

```powershell
cd c:\mobile\japanese\backend
python scripts/import_jlpt_data.py fetch-kanji --levels N5 N4 N3 N2 N1 --limit-per-level 100 --output src/main/resources/db/migration/V9__bulk_kanji.sql
```

Use `--limit-per-level 0` to fetch all JLPT kanji available on `kanjiapi.dev`.

## 2. Import Vocabulary CSV (JMdict / JLPT exports)

Expected columns:
`japanese,reading,romaji,english,level,category,example_sentence,example_translation,notes`

```powershell
python scripts/import_jlpt_data.py vocab-csv --input data/jlpt_vocab.csv --output src/main/resources/db/migration/V10__bulk_vocab.sql
```

## 3. Import Kanji CSV (KANJIDIC2 exports)

Expected columns:
`character,onyomi,kunyomi,meaning,stroke_count,level,example_word,example_reading,example_meaning`

```powershell
python scripts/import_jlpt_data.py kanji-csv --input data/jlpt_kanji.csv --output src/main/resources/db/migration/V9__bulk_kanji.sql
```

## Applying Generated Migrations

1. Review the generated `V9__*.sql` / `V10__*.sql` file.
2. Push to GitHub — Render auto-redeploys Spring Boot and Flyway executes the new migration safely on TiDB Cloud.
3. All rows use deterministic SHA-1 IDs + `INSERT IGNORE`, so re-running or importing overlapping datasets will never duplicate records.
