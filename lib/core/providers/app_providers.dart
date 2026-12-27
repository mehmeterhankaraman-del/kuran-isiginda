import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/app_theme.dart';

final themeModeProvider = StateProvider<AppThemeMode>((ref) => AppThemeMode.light);
final activeTabProvider = StateProvider<int>((ref) => 0);
final selectedSurahIdProvider = StateProvider<int>((ref) => 1);
final selectedMealKeyProvider = StateProvider<String>((ref) => 'diyanet');
final compareMealsProvider = StateProvider<bool>((ref) => false);
final widgetOpacityProvider = StateProvider<double>((ref) => 0.14);
