import 'package:flutter/material.dart';

class ElifbaLetter {
  final String arabic;
  final String name;
  final String note;

  const ElifbaLetter(this.arabic, this.name, this.note);
}

const List<ElifbaLetter> _letters = [
  ElifbaLetter('ا', 'Elif', 'İnce okunur, kendisinden sonra birleşmez'),
  ElifbaLetter('ب', 'Bâ', 'Dudak harfi'),
  ElifbaLetter('ت', 'Tâ', 'İnce okunur'),
  ElifbaLetter('ث', 'Sâ', 'Peltek s sesi'),
  ElifbaLetter('ج', 'Cîm', 'Orta dil harfi'),
  ElifbaLetter('ح', 'Hâ', 'Boğaz ortasından'),
  ElifbaLetter('خ', 'Hı', 'Kalın, boğaz üstünden'),
  ElifbaLetter('د', 'Dâl', 'Kendisinden sonra birleşmez'),
  ElifbaLetter('ذ', 'Zel', 'Peltek z sesi'),
  ElifbaLetter('ر', 'Râ', 'Kendisinden sonra birleşmez'),
  ElifbaLetter('ز', 'Zey', 'Keskin z sesi'),
  ElifbaLetter('س', 'Sîn', 'İnce s sesi'),
  ElifbaLetter('ش', 'Şîn', 'Ş sesi'),
  ElifbaLetter('ص', 'Sâd', 'Kalın s sesi'),
  ElifbaLetter('ض', 'Dâd', 'Kalın harf'),
  ElifbaLetter('ط', 'Tı', 'Kalın t sesi'),
  ElifbaLetter('ظ', 'Zı', 'Kalın peltek z'),
  ElifbaLetter('ع', 'Ayn', 'Boğaz ortasından'),
  ElifbaLetter('غ', 'Gayn', 'Kalın ğ/g sesi'),
  ElifbaLetter('ف', 'Fâ', 'Üst dişler alt dudağa değer'),
  ElifbaLetter('ق', 'Kâf', 'Kalın k sesi'),
  ElifbaLetter('ك', 'Kef', 'İnce k sesi'),
  ElifbaLetter('ل', 'Lâm', 'Dil ucu harfi'),
  ElifbaLetter('م', 'Mîm', 'Dudak harfi'),
  ElifbaLetter('ن', 'Nûn', 'Genizden destekli n'),
  ElifbaLetter('و', 'Vâv', 'Dudaklar yuvarlanır'),
  ElifbaLetter('ه', 'Hê', 'Boğaz dibinden ince h'),
  ElifbaLetter('ي', 'Yâ', 'İnce y sesi'),
];

class ElifbaScreen extends StatelessWidget {
  const ElifbaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elif-Bâ Dersleri'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.95,
        ),
        itemCount: _letters.length,
        itemBuilder: (context, index) {
          final letter = _letters[index];
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (_) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        letter.arabic,
                        style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        letter.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        letter.note,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              );
            },
            child: Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    letter.arabic,
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    letter.name,
                    style: const TextStyle(fontWeight: FontWeight.w500),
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
