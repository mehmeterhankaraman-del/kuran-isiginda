import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/quran_database.dart';
import '../../core/providers/app_providers.dart';

class SurahsScreen extends ConsumerWidget {
  const SurahsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: QuranDatabase.getSurahs(),
      builder: (context, snapshot) {
        final surahs = snapshot.data ?? [];
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: surahs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final s = surahs[i];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('\${s['id']}')),
                title: Text('\${s['name']} Suresi', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('\${s['meaning']} · \${s['ayah_count']} Ayet · \${s['revelation_type']}'),
                trailing: Text('\${s['arabic_name']}', style: const TextStyle(fontSize: 20)),
                onTap: () {
                  ref.read(selectedSurahIdProvider.notifier).state = s['id'] as int;
                  ref.read(activeTabProvider.notifier).state = 2;
                },
              ),
            );
          },
        );
      },
    );
  }
}
