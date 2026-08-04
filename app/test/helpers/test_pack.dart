import 'package:explorium/src/domain/pack/pack_models.dart';

PackDefinition makeTestPack({int cardCount = 12, int boardSize = 12}) {
  final text = LocalizedText(const {'fr': 'Test', 'en': 'Test'});
  return PackDefinition(
    schemaVersion: 1,
    id: 'test.pack',
    version: '1.0.0',
    certification: const PackCertification(
      authority: 'explorium-tests',
      status: 'development',
    ),
    defaultLocale: 'fr',
    supportedLocales: const ['fr', 'en'],
    title: text,
    description: text,
    coverImage: 'assets/packs/dinosaurs/images/pack-cover.png',
    boardSize: boardSize,
    theme: const PackTheme(accent: '#D88B3C', darkAccent: '#F0B76E'),
    questions: [
      PackQuestion(id: 'even', attributeId: 'even', label: text),
      PackQuestion(id: 'upper', attributeId: 'upper', label: text),
    ],
    cards: List.generate(
      cardCount,
      (index) => PackCard(
        id: 'card-$index',
        name: LocalizedText({'fr': 'Carte $index', 'en': 'Card $index'}),
        imageAsset: 'assets/packs/dinosaurs/images/pack-cover.png',
        attributes: {'even': index.isEven, 'upper': index >= cardCount ~/ 2},
      ),
    ),
  );
}
