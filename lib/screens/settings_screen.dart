import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final String selectedMeal;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  final ValueChanged<String> onMealChanged;

  const SettingsScreen({
    super.key,
    required this.selectedMeal,
    required this.themeMode,
    required this.onThemeChanged,
    required this.onMealChanged,
  });

  static const List<String> _meals = [
    'Diyanet İşleri',
    'Mehmet Okuyan',
    'Elmalılı Hamdi Yazır',
    'Süleymaniye Vakfı',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.translate),
            title: const Text('Meal Seçimi'),
            subtitle: Text(selectedMeal),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => SimpleDialog(
                  title: const Text('Meal Seçin'),
                  children: _meals
                      .map(
                        (meal) => RadioListTile<String>(
                          title: Text(meal),
                          value: meal,
                          groupValue: selectedMeal,
                          onChanged: (val) {
                            if (val != null) onMealChanged(val);
                            Navigator.pop(context);
                          },
                        ),
                      )
                      .toList(),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('Tema'),
            subtitle: Text(
              themeMode == ThemeMode.dark
                  ? 'Koyu Tema'
                  : themeMode == ThemeMode.light
                      ? 'Açık Tema'
                      : 'Sistem Varsayılanı',
            ),
            trailing: DropdownButton<ThemeMode>(
              value: themeMode,
              underline: const SizedBox(),
              onChanged: (val) {
                if (val != null) onThemeChanged(val);
              },
              items: const [
                DropdownMenuItem(value: ThemeMode.system, child: Text('Sistem')),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Açık')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Koyu')),
              ],
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("Kur'an Işığında: Elif-Bâ"),
            subtitle: Text('Reklamsız • Ücretsiz • Çevrimdışı'),
          ),
        ],
      ),
    );
  }
}
