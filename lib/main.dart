import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_shell.dart';
import 'core/providers/app_providers.dart';
import 'core/services/reminder_service.dart';
import 'core/services/widget_sync_service.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WidgetSyncService.initialize();
  await ReminderService.initialize();
  runApp(const ProviderScope(child: KuranIsigindaApp()));
}

class KuranIsigindaApp extends ConsumerWidget {
  const KuranIsigindaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final theme = switch (mode) {
      AppThemeMode.light => AppTheme.light(),
      AppThemeMode.sepia => AppTheme.sepia(),
      AppThemeMode.dark => AppTheme.dark(),
    };

    return MaterialApp(
      title: "Kur'an Işığında",
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: const AppShell(),
    );
  }
}
