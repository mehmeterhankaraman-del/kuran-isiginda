import 'dart:async';
import 'package:flutter/material.dart';
import 'screens/home_shell.dart';

void main() {
  runZonedGuarded(() {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(const KuranIsigindaApp());
  }, (error, stack) {
    debugPrint('Uygulama Hatası: $error');
  });
}

class KuranIsigindaApp extends StatelessWidget {
  const KuranIsigindaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kur'an Işığında",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      ),
      home: const HomeShell(),
    );
  }
}