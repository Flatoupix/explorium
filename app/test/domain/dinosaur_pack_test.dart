import 'dart:convert';
import 'dart:io';

import 'package:explorium/src/domain/pack/pack_models.dart';
import 'package:explorium/src/domain/pack/pack_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('development dinosaur pack is structurally valid', () {
    final source = File('assets/packs/dinosaurs/pack.json').readAsStringSync();
    final pack = PackDefinition.fromJson(
      jsonDecode(source)! as Map<String, dynamic>,
    );

    expect(() => const PackValidator().validate(pack), returnsNormally);
    expect(pack.cards, hasLength(32));
    expect(pack.cards.map((c) => c.imageAsset).toSet(), hasLength(32));
    for (final card in pack.cards) {
      expect(File(card.imageAsset).existsSync(), isTrue);
    }
    expect(
      pack.questions.map((q) => q.topic).toSet(),
      equals({"diet", "size", "legs", "head", "body", "period"}),
    );
    expect(pack.boardSize, 24);
    expect(pack.supportedLocales, containsAll(['fr', 'en']));
  });
}
