import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  Map<String, dynamic>? _data;

  @override
  void initState() {
    super.initState();
    rootBundle.loadString('assets/data/elifba_tecvid.json').then((raw) {
      setState(() => _data = jsonDecode(raw) as Map<String, dynamic>);
    });
  }

  @override
  Widget build(BuildContext context) {
    final letters = (_data?['letters'] as List<dynamic>?) ?? [];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: letters.length,
        itemBuilder: (context, i) {
          final item = letters[i] as Map<String, dynamic>;
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item['ar'] as String, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                Text(item['name'] as String, style: const TextStyle(fontSize: 11)),
              ],
            ),
          );
        },
      ),
    );
  }
}
