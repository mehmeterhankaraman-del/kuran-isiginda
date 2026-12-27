import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class MealSource {
  final String key;
  final String label;
  const MealSource(this.key, this.label);
}

const List<MealSource> kMealSources = [
  MealSource('diyanet', 'Diyanet İşleri'),
  MealSource('diyanetVakfi', 'Diyanet Vakfı'),
  MealSource('okuyan', 'Mehmet Okuyan'),
  MealSource('elmalili', 'Elmalılı Hamdi Yazır'),
  MealSource('bilmen', 'Ömer Nasuhi Bilmen'),
  MealSource('hayrat', 'Hayrat Neşriyat'),
  MealSource('omercelik', 'Ömer Çelik'),
];

class QuranDatabase {
  static Database? _db;

  static Future<Database> instance() async {
    if (_db != null) return _db!;
    final docsDir = await getApplicationDocumentsDirectory();
    final dbPath = join(docsDir.path, 'kuran_isiginda.db');

    if (!await File(dbPath).exists()) {
      final data = await rootBundle.load('assets/db/kuran_isiginda.db');
      final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      await File(dbPath).writeAsBytes(bytes, flush: true);
    }

    _db = await openDatabase(dbPath);
    return _db!;
  }

  static Future<List<Map<String, dynamic>>> getSurahs() async {
    final db = await instance();
    return db.query('surahs', orderBy: 'id ASC');
  }

  static Future<List<Map<String, dynamic>>> getAyahsWithMeals(int surahId) async {
    final db = await instance();
    final ayahs = await db.query(
      'ayahs',
      where: 'surah_id = ?',
      whereArgs: [surahId],
      orderBy: 'ayah_number ASC',
    );
    final translations = await db.query(
      'translations',
      where: 'surah_id = ?',
      whereArgs: [surahId],
    );

    final mealMap = <int, Map<String, String>>{};
    for (final row in translations) {
      final n = row['ayah_number'] as int;
      mealMap.putIfAbsent(n, () => {});
      mealMap[n]![row['source_key'] as String] = row['text'] as String;
    }

    return ayahs.map((a) {
      final n = a['ayah_number'] as int;
      return {
        ...a,
        'meals': mealMap[n] ?? <String, String>{},
      };
    }).toList();
  }
}
