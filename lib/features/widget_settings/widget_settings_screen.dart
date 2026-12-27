import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/widget_sync_service.dart';

class WidgetSettingsScreen extends ConsumerWidget {
  const WidgetSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opacity = ref.watch(widgetOpacityProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Şeffaf Ana Ekran & Kilit Ekranı Widget', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Sadece doğrulanmış Kur'an ayetleri gösterilir.', style: TextStyle(fontSize: 12)),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Arka Plan Şeffaflığı: %\${(opacity * 100).round()}'),
                Slider(
                  value: opacity,
                  min: 0.0,
                  max: 0.40,
                  divisions: 20,
                  onChanged: (v) => ref.read(widgetOpacityProvider.notifier).state = v,
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: () async {
                    await WidgetSyncService.updateAyahWidget(
                      surahId: 103,
                      surahName: 'Asr',
                      ayahNumber: 3,
                      arabicText: 'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
                      mealText: 'Ancak iman edip salih ameller işleyenler, birbirlerine hakkı ve sabrı tavsiye edenler hariç.',
                      glassOpacity: opacity,
                      showArabic: true,
                      lockShowArabic: false,
                    );
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Widget ayeti güncellendi')),
                      );
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Widget'ı Şimdi Güncelle"),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
