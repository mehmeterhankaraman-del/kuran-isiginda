import 'package:flutter/material.dart';

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  double _speed = 1.0;
  bool _playing = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Sesli Tilavet · Arka Plan & Arama Korumalı', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    _speed = _speed >= 1.5 ? 0.75 : _speed + 0.25;
                  });
                },
                child: Text('\${_speed}x'),
              ),
              const SizedBox(width: 16),
              FilledButton(
                onPressed: () => setState(() => _playing = !_playing),
                child: Icon(_playing ? Icons.pause : Icons.play_arrow),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
