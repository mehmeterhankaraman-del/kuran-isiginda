import 'package:flutter/material.dart';
import '../data/surahs_data.dart';

class SurahDetailScreen extends StatelessWidget {
  final SurahInfo surah;
  final String selectedMeal;

  const SurahDetailScreen({
    super.key,
    required this.surah,
    required this.selectedMeal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${surah.number}. ${surah.nameTr} Suresi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    surah.nameAr,
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${surah.revelationType} • ${surah.ayahCount} Ayet',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Aktif Meal: $selectedMeal',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (surah.number != 9)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
            ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'SQLite ayet ve meal veritabanı bağlandığında ${surah.nameTr} suresinin '
                'tüm ${surah.ayahCount} ayeti ve $selectedMeal meali burada çevrimdışı olarak listelenecektir.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
