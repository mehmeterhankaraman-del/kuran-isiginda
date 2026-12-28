import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah.dart';

class QuranService {
  static const String _baseUrl = 'https://api.alquran.cloud/v1';

  Future<List<Surah>> fetchSurahs() async {
    final response = await http.get(Uri.parse('$_baseUrl/surah'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((e) {
        return Surah(
          number: e['number'] as int,
          nameTr: e['englishName'] as String,
          nameAr: e['name'] as String,
          revelationType: e['revelationType'] == 'Meccan' ? 'Mekki' : 'Medeni',
          verseCount: e['numberOfAyahs'] as int,
        );
      }).toList();
    }
    throw Exception('Sure listesi yüklenemedi.');
  }

  Future<List<Verse>> fetchSurahVerses(
    int surahNumber, {
    String edition = 'tr.diyanet',
  }) async {
    final url = '$_baseUrl/surah/$surahNumber/editions/quran-uthmani,$edition';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      final arabicAyahs = data[0]['ayahs'] as List;
      final trAyahs = data[1]['ayahs'] as List;

      return List.generate(arabicAyahs.length, (i) {
        return Verse(
          number: arabicAyahs[i]['numberInSurah'] as int,
          arabic: arabicAyahs[i]['text'] as String,
          translation: trAyahs[i]['text'] as String,
        );
      });
    }
    throw Exception('Ayetler yüklenemedi.');
  }
}