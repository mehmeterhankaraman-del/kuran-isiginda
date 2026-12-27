import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset('assets/icon/app_icon.png', width: 44, height: 44),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selâmün Aleyküm', style: TextStyle(fontSize: 12)),
                  Text("Kur'an Işığında", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Chip(
              label: const Text('Reklamsız', style: TextStyle(fontSize: 11)),
              backgroundColor: AppTheme.emerald.withOpacity(0.12),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF0E4D34), Color(0xFF1F7A54)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('KALDIĞIN YERDEN DEVAM', style: TextStyle(color: Colors.white70, fontSize: 11)),
              const SizedBox(height: 6),
              const Text('Fâtiha Suresi · Ayet 1', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(selectedSurahIdProvider.notifier).state = 1;
                  ref.read(activeTabProvider.notifier).state = 2;
                },
                icon: const Icon(Icons.menu_book_rounded, size: 18),
                label: const Text('Okumaya Devam Et'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
