import 'package:flutter/material.dart';
import 'screens/quran_screen.dart';
import 'screens/elifba_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KuranIsigindaApp());
}

class KuranIsigindaApp extends StatefulWidget {
  const KuranIsigindaApp({super.key});

  @override
  State<KuranIsigindaApp> createState() => _KuranIsigindaAppState();
}

class _KuranIsigindaAppState extends State<KuranIsigindaApp> {
  ThemeMode _themeMode = ThemeMode.system;
  String _selectedMeal = 'Diyanet İşleri';

  void _toggleTheme(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  void _changeMeal(String meal) {
    setState(() => _selectedMeal = meal);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kur'an Işığında: Elif-Bâ",
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: MainNavigationScreen(
        selectedMeal: _selectedMeal,
        themeMode: _themeMode,
        onThemeChanged: _toggleTheme,
        onMealChanged: _changeMeal,
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  final String selectedMeal;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  final ValueChanged<String> onMealChanged;

  const MainNavigationScreen({
    super.key,
    required this.selectedMeal,
    required this.themeMode,
    required this.onThemeChanged,
    required this.onMealChanged,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      QuranScreen(selectedMeal: widget.selectedMeal),
      const ElifbaScreen(),
      SettingsScreen(
        selectedMeal: widget.selectedMeal,
        themeMode: widget.themeMode,
        onThemeChanged: widget.onThemeChanged,
        onMealChanged: widget.onMealChanged,
      ),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: "Kur'an",
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Elif-Bâ',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ayarlar',
          ),
        ],
      ),
    );
  }
}
