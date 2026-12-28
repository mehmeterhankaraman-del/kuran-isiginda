import 'package:flutter/material.dart';
import '../data/surahs_data.dart';
import 'surah_detail_screen.dart';

class QuranScreen extends StatefulWidget {
  final String selectedMeal;

  const QuranScreen({super.key, required this.selectedMeal});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filtered = allSurahs.where((s) {
      final q = _searchQuery.toLowerCase();
      return s.nameTr.toLowerCase().contains(q) ||
          s.number.toString() == q ||
          s.nameAr.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kur'an Işığında"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Sure ara (örn: Yâsîn, 36)...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final surah = filtered[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${surah.number}'),
                  ),
                  title: Text(
                    surah.nameTr,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('${surah.revelationType} • ${surah.ayahCount} Ayet'),
                  trailing: Text(
                    surah.nameAr,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SurahDetailScreen(
                          surah: surah,
                          selectedMeal: widget.selectedMeal,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
