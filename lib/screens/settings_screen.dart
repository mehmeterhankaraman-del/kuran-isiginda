import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.menu_book_outlined),
            title: Text('Varsayılan Meal'),
            subtitle: Text('Diyanet İşleri Başkanlığı (tr.diyanet)'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.record_voice_over_outlined),
            title: Text('Sesli Okuyan (Kari)'),
            subtitle: Text('Mişari Raşid el-Afasi'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Uygulama Sürümü'),
            subtitle: Text("Kur'an Işığında v2.0.0"),
          ),
        ],
      ),
    );
  }
}