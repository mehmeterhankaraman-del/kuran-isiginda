import 'package:flutter/material.dart';

class ElifbaLetter {
  final String char;
  final String name;
  final String sound;
  final String hint;

  const ElifbaLetter({
    required this.char,
    required this.name,
    required this.sound,
    required this.hint,
  });
}

class ElifbaScreen extends StatelessWidget {
  const ElifbaScreen({super.key});

  static const List<ElifbaLetter> _letters = [
    ElifbaLetter(char: 'ا', name: 'Elif', sound: 'a / e / i / u', hint: 'Harekeye göre okunur, kendinden sonrakiyle birleşmez.'),
    ElifbaLetter(char: 'ب', name: 'Be', sound: 'b', hint: 'Altında tek nokta vardır.'),
    ElifbaLetter(char: 'ت', name: 'Te', sound: 't', hint: 'Üstünde iki nokta vardır.'),
    ElifbaLetter(char: 'ث', name: 'Se', sound: 's (peltek)', hint: 'Dil ucunu ön dişlere değdirerek peltek okunur.'),
    ElifbaLetter(char: 'ج', name: 'Cim', sound: 'c', hint: 'İçinde/altında tek nokta vardır.'),
    ElifbaLetter(char: 'ح', name: 'Ha', sound: 'h', hint: 'Boğaz ortasından, pürüzsüz çıkarılır.'),
    ElifbaLetter(char: 'خ', name: 'Hı', sound: 'h (kalın)', hint: 'Üstünde tek nokta vardır, boğazdan hırıltılı çıkar.'),
    ElifbaLetter(char: 'د', name: 'Dal', sound: 'd', hint: 'Kendinden sonraki harfle birleşmez.'),
    ElifbaLetter(char: 'ذ', name: 'Zel', sound: 'z (peltek)', hint: 'Peltek z sesidir, sonrakiyle birleşmez.'),
    ElifbaLetter(char: 'ر', name: 'Ra', sound: 'r', hint: 'Kendinden sonraki harfle birleşmez.'),
    ElifbaLetter(char: 'ز', name: 'Ze', sound: 'z', hint: 'Keskin z sesidir, sonrakiyle birleşmez.'),
    ElifbaLetter(char: 'س', name: 'Sin', sound: 's', hint: 'İnce ve keskin s sesidir.'),
    ElifbaLetter(char: 'ش', name: 'Şın', sound: 'ş', hint: 'Üstünde üç nokta vardır.'),
    ElifbaLetter(char: 'ص', name: 'Sad', sound: 's (kalın)', hint: 'Kalın ve dolgun s sesidir.'),
    ElifbaLetter(char: 'ض', name: 'Dad', sound: 'd / z (kalın)', hint: 'Kalın bir harftir, üstünde tek nokta vardır.'),
    ElifbaLetter(char: 'ط', name: 'Tı', sound: 't (kalın)', hint: 'Kalın t sesidir.'),
    ElifbaLetter(char: 'ظ', name: 'Zı', sound: 'z (kalın/peltek)', hint: 'Kalın ve peltek z sesidir.'),
    ElifbaLetter(char: 'ع', name: 'Ayn', sound: 'a / e (boğazdan)', hint: 'Boğaz ortasından sıkılarak çıkarılır.'),
    ElifbaLetter(char: 'غ', name: 'Gayn', sound: 'ğ / g', hint: 'Boğazdan kalın ğ gibi çıkarılır.'),
    ElifbaLetter(char: 'ف', name: 'Fe', sound: 'f', hint: 'Üstünde tek nokta vardır.'),
    ElifbaLetter(char: 'ق', name: 'Kaf', sound: 'k (kalın)', hint: 'Boğaz gerisinden kalın k sesiyle çıkar.'),
    ElifbaLetter(char: 'ك', name: 'Kef', sound: 'k (ince)', hint: 'İnce k sesidir.'),
    ElifbaLetter(char: 'ل', name: 'Lam', sound: 'l', hint: 'Türkçedeki l sesine benzer.'),
    ElifbaLetter(char: 'م', name: 'Mim', sound: 'm', hint: 'Dudaklar birleşerek çıkar.'),
    ElifbaLetter(char: 'ن', name: 'Nun', sound: 'n', hint: 'Üstünde tek nokta vardır.'),
    ElifbaLetter(char: 'و', name: 'Vav', sound: 'v', hint: 'Dudaklar yuvarlatılır, sonrakiyle birleşmez.'),
    ElifbaLetter(char: 'ه', name: 'He', sound: 'h', hint: 'Göğüsten yumuşak bir h sesiyle çıkar.'),
    ElifbaLetter(char: 'ي', name: 'Ye', sound: 'y', hint: 'Altında iki nokta vardır.'),
  ];

  void _showLetterDetail(BuildContext context, ElifbaLetter letter) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              letter.char,
              style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              letter.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Chip(label: Text('Okunuş: ${letter.sound}')),
            const SizedBox(height: 12),
            Text(
              letter.hint,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elif-Bâ Dersleri'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.95,
        ),
        itemCount: _letters.length,
        itemBuilder: (context, index) {
          final letter = _letters[index];
          return Card(
            elevation: 1,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _showLetterDetail(context, letter),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    letter.char,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    letter.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}