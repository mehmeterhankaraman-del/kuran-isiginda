CREATE TABLE IF NOT EXISTS surahs (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  arabic_name TEXT NOT NULL,
  meaning TEXT NOT NULL,
  revelation_type TEXT NOT NULL,
  page_number INTEGER NOT NULL,
  ayah_count INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS ayahs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  surah_id INTEGER NOT NULL,
  ayah_number INTEGER NOT NULL,
  arabic_text TEXT NOT NULL,
  transliteration TEXT NOT NULL,
  FOREIGN KEY (surah_id) REFERENCES surahs(id)
);

CREATE TABLE IF NOT EXISTS translations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  surah_id INTEGER NOT NULL,
  ayah_number INTEGER NOT NULL,
  source_key TEXT NOT NULL,
  text TEXT NOT NULL,
  UNIQUE(surah_id, ayah_number, source_key)
);

CREATE TABLE IF NOT EXISTS bookmarks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  surah_id INTEGER NOT NULL,
  ayah_number INTEGER NOT NULL,
  kind TEXT NOT NULL DEFAULT 'favorite', -- 'last_read' | 'favorite'
  created_at TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_ayahs_surah ON ayahs(surah_id, ayah_number);
CREATE INDEX IF NOT EXISTS idx_translations_lookup ON translations(surah_id, ayah_number, source_key);
