#!/usr/bin/env python3
"""
Kur'an Işığında — 114 Sure / 6.236 Ayet SQLite Veritabanı Oluşturucu

Açık kaynak AlQuran.cloud API'sinden (Tanzil/Uthmani Arapça metin, Türkçe okunuş
ve açık Türkçe mealler) 114 surenin tamamını çekip Flutter uygulamasının
`assets/db/kuran_isiginda.db` şemasına uygun çevrimdışı SQLite veritabanı üretir.

Harici Python paketi gerektirmez (yalnızca Python 3 standart kütüphanesi).

Kullanım:
  python3 build_full_quran_db.py --output assets/db/kuran_isiginda.db

İsteğe bağlı — telif izni alınmış ek mealleri (ör. okuyan.json, bilmen.json,
hayrat.json, omercelik.json) yerel klasörden içe aktarma:
  python3 build_full_quran_db.py \
      --output assets/db/kuran_isiginda.db \
      --extra-meals-dir ./lisansli_mealler
"""

from __future__ import annotations

import argparse
import csv
import json
import sqlite3
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path
from typing import Dict, List, Tuple

API_BASE = "https://api.alquran.cloud/v1/quran/{edition}"

# Flutter quran_database.dart içindeki source_key değerleriyle birebir eşleşir.
OPEN_SOURCE_EDITIONS: Dict[str, str] = {
    "diyanet": "tr.diyanet",
    "diyanetVakfi": "tr.vakfi",
    "elmalili": "tr.yazir",
}

# 114 Surenin Türkçe adları ve kısa anlamları (id: (Türkçe Ad, Anlam))
TURKISH_SURAH_META: Dict[int, Tuple[str, str]] = {
    1: ("Fâtiha", "Açılış"),
    2: ("Bakara", "İnek"),
    3: ("Âl-i İmrân", "İmrân Ailesi"),
    4: ("Nisâ", "Kadınlar"),
    5: ("Mâide", "Sofra"),
    6: ("En'âm", "En'âm (Davarlar)"),
    7: ("A'râf", "Yüksek Yerler"),
    8: ("Enfâl", "Ganimetler"),
    9: ("Tevbe", "Tövbe"),
    10: ("Yûnus", "Hz. Yûnus"),
    11: ("Hûd", "Hz. Hûd"),
    12: ("Yûsuf", "Hz. Yûsuf"),
    13: ("Ra'd", "Gök Gürültüsü"),
    14: ("İbrâhîm", "Hz. İbrâhîm"),
    15: ("Hicr", "Hicr Bölgesi"),
    16: ("Nahl", "Bal Arısı"),
    17: ("İsrâ", "Gece Yürüyüşü"),
    18: ("Kehf", "Mağara"),
    19: ("Meryem", "Hz. Meryem"),
    20: ("Tâhâ", "Tâ-Hâ"),
    21: ("Enbiyâ", "Peygamberler"),
    22: ("Hac", "Hac İbadeti"),
    23: ("Mü'minûn", "Müminler"),
    24: ("Nûr", "Işık / Nur"),
    25: ("Furkân", "Hak ile Bâtılı Ayıran"),
    26: ("Şuarâ", "Şairler"),
    27: ("Neml", "Karınca"),
    28: ("Kasas", "Kıssalar"),
    29: ("Ankebût", "Örümcek"),
    30: ("Rûm", "Rumlular"),
    31: ("Lokmân", "Hz. Lokmân"),
    32: ("Secde", "Secde"),
    33: ("Ahzâb", "Gruplar"),
    34: ("Sebe'", "Sebe' Halkı"),
    35: ("Fâtır", "Yaratan"),
    36: ("Yâsîn", "Yâ-Sîn"),
    37: ("Sâffât", "Saf Tutanlar"),
    38: ("Sâd", "Sâd"),
    39: ("Zümer", "Zümreler"),
    40: ("Mü'min", "Mümin / Gâfir"),
    41: ("Fussilet", "Açıklanmış"),
    42: ("Şûrâ", "Danışma"),
    43: ("Zuhruf", "Altın Süsler"),
    44: ("Duhân", "Duman"),
    45: ("Câsiye", "Diz Çökenler"),
    46: ("Ahkâf", "Kum Tepeleri"),
    47: ("Muhammed", "Hz. Muhammed (s.a.v.)"),
    48: ("Fetih", "Fetih"),
    49: ("Hucurât", "Odalar"),
    50: ("Kâf", "Kâf"),
    51: ("Zâriyât", "Savurup Dağıtanlar"),
    52: ("Tûr", "Tûr Dağı"),
    53: ("Necm", "Yıldız"),
    54: ("Kamer", "Ay"),
    55: ("Rahmân", "Rahmân"),
    56: ("Vâkıa", "Kıyamet Olayı"),
    57: ("Hadîd", "Demir"),
    58: ("Mücâdele", "Mücadele"),
    59: ("Haşr", "Toplanma"),
    60: ("Mümtehine", "Sınanan Kadın"),
    61: ("Saf", "Saf Düzeni"),
    62: ("Cuma", "Cuma Günü"),
    63: ("Münâfikûn", "Münafıklar"),
    64: ("Tegâbün", "Aldanma"),
    65: ("Talâk", "Boşanma"),
    66: ("Tahrîm", "Haram Kılma"),
    67: ("Mülk", "Hükümranlık"),
    68: ("Kalem", "Kalem"),
    69: ("Hâkka", "Gerçekleşecek Olan"),
    70: ("Meâric", "Yükselme Dereceleri"),
    71: ("Nûh", "Hz. Nûh"),
    72: ("Cin", "Cinler"),
    73: ("Müzzemmil", "Örtünüp Bürünen"),
    74: ("Müddessir", "Bürünen"),
    75: ("Kıyâmet", "Kıyamet"),
    76: ("İnsân", "İnsan"),
    77: ("Mürselât", "Gönderilenler"),
    78: ("Nebe'", "Büyük Haber"),
    79: ("Nâziât", "Söküp Çıkaranlar"),
    80: ("Abese", "Yüzünü Ekşitti"),
    81: ("Tekvîr", "Dürülme"),
    82: ("İnfitâr", "Yarılma"),
    83: ("Mutaffifîn", "Ölçüde Hile Yapanlar"),
    84: ("İnşikâk", "Çatlayıp Yarılma"),
    85: ("Burûc", "Burçlar"),
    86: ("Târık", "Gece Gelen Yıldız"),
    87: ("A'lâ", "En Yüce"),
    88: ("Gâşiye", "Kaplayıp Bürüyecek Olan"),
    89: ("Fecr", "Tan Yeri"),
    90: ("Beled", "Şehir"),
    91: ("Şems", "Güneş"),
    92: ("Leyl", "Gece"),
    93: ("Duhâ", "Kuşluk Vakti"),
    94: ("İnşirâh", "Ferahlık"),
    95: ("Tîn", "İncir"),
    96: ("Alak", "Alak / Okumak"),
    97: ("Kadir", "Kadir Gecesi"),
    98: ("Beyyine", "Apaçık Delil"),
    99: ("Zilzâl", "Sarsıntı"),
    100: ("Âdiyât", "Koşan Atlar"),
    101: ("Kâria", "Çarpan Felaket"),
    102: ("Tekâsür", "Çoğaltma Yarışı"),
    103: ("Asr", "Zaman / İkindi"),
    104: ("Hümeze", "Alay Eden"),
    105: ("Fîl", "Fil Olayı"),
    106: ("Kureyş", "Kureyş Kabilesi"),
    107: ("Mâûn", "Yardımlaşma"),
    108: ("Kevser", "Bol Nimet"),
    109: ("Kâfirûn", "İnkârcılar"),
    110: ("Nasr", "Yardım"),
    111: ("Tebbet", "Tebbet / Mesed"),
    112: ("İhlâs", "Samimiyet / Tevhid"),
    113: ("Felak", "Sabah Aydınlığı"),
    114: ("Nâs", "İnsanlar"),
}

SCHEMA_SQL = """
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
  kind TEXT NOT NULL DEFAULT 'favorite',
  created_at TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_ayahs_surah ON ayahs(surah_id, ayah_number);
CREATE INDEX IF NOT EXISTS idx_translations_lookup ON translations(surah_id, ayah_number, source_key);
"""


def clean_arabic(text: str) -> str:
    """iOS/Android fallback fontlarında kutu (tofu) çıkaran superscript dagger alif'i temizler."""
    return text.replace("\u0670", "").strip()


def fetch_edition(edition: str, retries: int = 3) -> dict:
    """AlQuran.cloud API'sinden tam 114 surelik edition JSON'ını indirir."""
    url = API_BASE.format(edition=edition)
    headers = {"User-Agent": "KuranIsigindaDBBuilder/1.0"}
    last_err: Exception | None = None

    for attempt in range(1, retries + 1):
        try:
            print(f"[İndiriliyor] {edition} (deneme {attempt}/{retries})...")
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=60) as resp:
                payload = json.loads(resp.read().decode("utf-8"))
            if payload.get("code") != 200 or "data" not in payload:
                raise RuntimeError(f"Beklenmeyen API yanıtı ({edition}): {payload.get('status')}")
            return payload["data"]
        except (urllib.error.URLError, TimeoutError, RuntimeError) as exc:
            last_err = exc
            if attempt < retries:
                time.sleep(2 * attempt)

    raise RuntimeError(f"{edition} indirilemedi: {last_err}")


def load_extra_meal_file(path: Path) -> List[Tuple[int, int, str]]:
    """
    Yerel JSON veya CSV dosyasından ek meal satırlarını okur.
    Desteklenen formatlar:
      - JSON nesnesi: {"1:1": "Rahman ve Rahim...", "1:2": "..."}
      - JSON listesi: [{"surah_id": 1, "ayah_number": 1, "text": "..."}, ...]
      - CSV: surah_id,ayah_number,text (başlıklı)
    """
    rows: List[Tuple[int, int, str]] = []
    suffix = path.suffix.lower()

    if suffix == ".json":
        data = json.loads(path.read_text(encoding="utf-8"))
        if isinstance(data, dict):
            for key, text in data.items():
                surah_s, ayah_s = str(key).split(":", 1)
                rows.append((int(surah_s), int(ayah_s), str(text).strip()))
        elif isinstance(data, list):
            for item in data:
                rows.append((
                    int(item["surah_id"]),
                    int(item["ayah_number"]),
                    str(item["text"]).strip(),
                ))
        else:
            raise ValueError(f"Desteklenmeyen JSON yapısı: {path}")
    elif suffix == ".csv":
        with path.open("r", encoding="utf-8-sig", newline="") as f:
            reader = csv.DictReader(f)
            for item in reader:
                rows.append((
                    int(item["surah_id"]),
                    int(item["ayah_number"]),
                    str(item["text"]).strip(),
                ))
    else:
        raise ValueError(f"Yalnızca .json ve .csv desteklenir: {path}")

    return rows


def build_database(output_path: Path, extra_meals_dir: Path | None) -> None:
    arabic_data = fetch_edition("quran-uthmani")
    translit_data = fetch_edition("tr.transliteration")

    translit_map: Dict[Tuple[int, int], str] = {}
    for surah in translit_data["surahs"]:
        sid = int(surah["number"])
        for ayah in surah["ayahs"]:
            translit_map[(sid, int(ayah["numberInSurah"]))] = str(ayah["text"]).strip()

    meal_payloads: Dict[str, dict] = {}
    for source_key, edition_id in OPEN_SOURCE_EDITIONS.items():
        meal_payloads[source_key] = fetch_edition(edition_id)

    output_path.parent.mkdir(parents=True, exist_ok=True)
    if output_path.exists():
        output_path.unlink()

    conn = sqlite3.connect(output_path)
    try:
        conn.executescript(SCHEMA_SQL)
        cur = conn.cursor()

        # 1. Sureler ve Ayetler
        for surah in arabic_data["surahs"]:
            sid = int(surah["number"])
            tr_name, tr_meaning = TURKISH_SURAH_META.get(
                sid, (surah["englishName"], surah["englishNameTranslation"])
            )
            rev_raw = str(surah.get("revelationType", "Meccan")).lower()
            rev_tr = "Mekkî" if "mecc" in rev_raw else "Medenî"
            ayahs = surah["ayahs"]
            first_page = int(ayahs[0].get("page", 1)) if ayahs else 1

            cur.execute(
                """
                INSERT INTO surahs (id, name, arabic_name, meaning, revelation_type, page_number, ayah_count)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (sid, tr_name, surah["name"], tr_meaning, rev_tr, first_page, len(ayahs)),
            )

            ayah_rows = []
            for ayah in ayahs:
                anum = int(ayah["numberInSurah"])
                ayah_rows.append((
                    sid,
                    anum,
                    clean_arabic(str(ayah["text"])),
                    translit_map.get((sid, anum), ""),
                ))

            cur.executemany(
                """
                INSERT INTO ayahs (surah_id, ayah_number, arabic_text, transliteration)
                VALUES (?, ?, ?, ?)
                """,
                ayah_rows,
            )

        # 2. Açık Kaynak Türkçe Mealler
        for source_key, payload in meal_payloads.items():
            t_rows = []
            for surah in payload["surahs"]:
                sid = int(surah["number"])
                for ayah in surah["ayahs"]:
                    t_rows.append((
                        sid,
                        int(ayah["numberInSurah"]),
                        source_key,
                        str(ayah["text"]).strip(),
                    ))
            cur.executemany(
                """
                INSERT OR REPLACE INTO translations (surah_id, ayah_number, source_key, text)
                VALUES (?, ?, ?, ?)
                """,
                t_rows,
            )

        # 3. İsteğe bağlı yerel lisanslı ek mealler (dosya adı = source_key, örn. okuyan.json)
        if extra_meals_dir and extra_meals_dir.exists():
            for file_path in sorted(extra_meals_dir.iterdir()):
                if file_path.suffix.lower() not in {".json", ".csv"}:
                    continue
                source_key = file_path.stem
                extra_rows = load_extra_meal_file(file_path)
                cur.executemany(
                    """
                    INSERT OR REPLACE INTO translations (surah_id, ayah_number, source_key, text)
                    VALUES (?, ?, ?, ?)
                    """,
                    [(s, a, source_key, t) for s, a, t in extra_rows],
                )
                print(f"[Ek Meal Eklendi] {source_key}: {len(extra_rows)} ayet ({file_path.name})")

        conn.commit()
        conn.execute("VACUUM")
        conn.execute("ANALYZE")

        # 4. Bütünlük Doğrulaması
        surah_count = cur.execute("SELECT COUNT(*) FROM surahs").fetchone()[0]
        ayah_count = cur.execute("SELECT COUNT(*) FROM ayahs").fetchone()[0]
        empty_arabic = cur.execute(
            "SELECT COUNT(*) FROM ayahs WHERE arabic_text IS NULL OR TRIM(arabic_text) = ''"
        ).fetchone()[0]
        meal_summary = cur.execute(
            "SELECT source_key, COUNT(*) FROM translations GROUP BY source_key ORDER BY source_key"
        ).fetchall()

        assert surah_count == 114, f"114 sure bekleniyordu, {surah_count} bulundu!"
        assert ayah_count == 6236, f"6236 ayet bekleniyordu, {ayah_count} bulundu!"
        assert empty_arabic == 0, f"Boş Arapça metinli {empty_arabic} ayet var!"

        size_mb = output_path.stat().st_size / (1024 * 1024)
        print("\n=== VERİTABANI DOĞRULAMA BAŞARILI ===")
        print(f"Çıktı dosyası : {output_path} ({size_mb:.2f} MB)")
        print(f"Toplam sure   : {surah_count}")
        print(f"Toplam ayet   : {ayah_count}")
        for key, cnt in meal_summary:
            print(f"  - Meal '{key}': {cnt} ayet")
    finally:
        conn.close()


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Kur'an Işığında için 114 sure / 6.236 ayet SQLite veritabanı oluşturur."
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("assets/db/kuran_isiginda.db"),
        help="Oluşturulacak SQLite dosya yolu (varsayılan: assets/db/kuran_isiginda.db)",
    )
    parser.add_argument(
        "--extra-meals-dir",
        type=Path,
        default=None,
        help="Telif izni alınmış ek meallerin (.json/.csv) bulunduğu klasör (dosya adı = source_key)",
    )
    args = parser.parse_args()
    build_database(args.output, args.extra_meals_dir)
    return 0


if __name__ == "__main__":
    sys.exit(main())