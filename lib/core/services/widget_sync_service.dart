import 'package:home_widget/home_widget.dart';

class WidgetSyncService {
  static const String iOSAppGroupId = 'group.com.kuranisiginda.shared';
  static const String iOSWidgetName = 'KuranIsigindaWidget';
  static const String androidWidgetName = 'AyahGlanceWidgetReceiver';

  static Future<void> initialize() async {
    await HomeWidget.setAppGroupId(iOSAppGroupId);
  }

  /// Sadece doğrulanmış Kur'an ayetini ana ekran ve kilit ekranı widget'ına iletir.
  static Future<void> updateAyahWidget({
    required int surahId,
    required String surahName,
    required int ayahNumber,
    required String arabicText,
    required String mealText,
    required double glassOpacity,
    required bool showArabic,
    required bool lockShowArabic,
  }) async {
    await HomeWidget.saveWidgetData<int>('surah_id', surahId);
    await HomeWidget.saveWidgetData<String>('surah_name', surahName);
    await HomeWidget.saveWidgetData<int>('ayah_number', ayahNumber);
    await HomeWidget.saveWidgetData<String>('arabic_text', arabicText);
    await HomeWidget.saveWidgetData<String>('meal_text', mealText);
    await HomeWidget.saveWidgetData<double>('glass_opacity', glassOpacity);
    await HomeWidget.saveWidgetData<bool>('show_arabic', showArabic);
    await HomeWidget.saveWidgetData<bool>('lock_show_arabic', lockShowArabic);

    await HomeWidget.updateWidget(
      iOSName: iOSWidgetName,
      androidName: androidWidgetName,
    );
  }
}
