import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/providers/app_providers.dart';
import 'features/home/home_screen.dart';
import 'features/surahs/surahs_screen.dart';
import 'features/reader/reader_screen.dart';
import 'features/audio/audio_screen.dart';
import 'features/learn/learn_screen.dart';
import 'features/widget_settings/widget_settings_screen.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  static const _screens = [
    HomeScreen(),
    SurahsScreen(),
    ReaderScreen(),
    AudioScreen(),
    LearnScreen(),
    WidgetSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabIndex = ref.watch(activeTabProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Kur'an Işığında"), centerTitle: true),
      body: _screens[tabIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabIndex,
        onDestinationSelected: (i) => ref.read(activeTabProvider.notifier).state = i,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Ana'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Sureler'),
          NavigationDestination(icon: Icon(Icons.format_align_right), label: 'Okuma'),
          NavigationDestination(icon: Icon(Icons.headphones_outlined), label: 'Dinle'),
          NavigationDestination(icon: Icon(Icons.school_outlined), label: 'Öğren'),
          NavigationDestination(icon: Icon(Icons.widgets_outlined), label: 'Widget'),
        ],
      ),
    );
  }
}
