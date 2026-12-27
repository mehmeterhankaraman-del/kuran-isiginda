import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/quran_database.dart';
import '../../core/providers/app_providers.dart';

class ReaderScreen extends ConsumerStatefulWidget {
  const ReaderScreen({super.key});

  @override
  ConsumerState<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends ConsumerState<ReaderScreen> {
  bool _dropdownOpen = false;

  @override
  Widget build(BuildContext context) {
    final surahId = ref.watch(selectedSurahIdProvider);
    final mealKey = ref.watch(selectedMealKeyProvider);
    final compareMode = ref.watch(compareMealsProvider);
    final activeMealLabel = kMealSources.firstWhere((m) => m.key == mealKey).label;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: QuranDatabase.getAyahsWithMeals(surahId),
      builder: (context, snapshot) {
        final ayahs = snapshot.data ?? [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _dropdownOpen = !_dropdownOpen),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(compareMode ? 'Tüm Mealler (7)' : activeMealLabel),
                        Icon(_dropdownOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonal(
                  onPressed: () {
                    ref.read(compareMealsProvider.notifier).state = !compareMode;
                    setState(() => _dropdownOpen = false);
                  },
                  child: const Text('Karşılaştır'),
                ),
              ],
            ),
            if (_dropdownOpen)
              Card(
                margin: const EdgeInsets.only(top: 8),
                child: Column(
                  children: kMealSources.map((m) {
                    final selected = !compareMode && mealKey == m.key;
                    return ListTile(
                      dense: true,
                      title: Text(m.label),
                      trailing: selected ? const Icon(Icons.check, size: 18) : null,
                      onTap: () {
                        ref.read(selectedMealKeyProvider.notifier).state = m.key;
                        ref.read(compareMealsProvider.notifier).state = false;
                        setState(() => _dropdownOpen = false);
                      },
                    );
                  }).toList(),
                ),
              ),
            const SizedBox(height: 12),
            ...ayahs.map((a) {
              final meals = a['meals'] as Map<String, String>;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Ayet \${a['ayah_number']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        a['arabic_text'] as String,
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(fontSize: 26, height: 1.9),
                      ),
                      const SizedBox(height: 8),
                      Text(a['transliteration'] as String, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
                      const SizedBox(height: 8),
                      if (compareMode)
                        ...kMealSources.map((m) => Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                  Text(meals[m.key] ?? ''),
                                ],
                              ),
                            ))
                      else
                        Text(meals[mealKey] ?? '', style: const TextStyle(fontSize: 14, height: 1.5)),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
