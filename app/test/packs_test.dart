import 'package:explorium/src/presentation/solo/question_picture.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:explorium/src/domain/pack/pack_models.dart';
import 'package:explorium/src/domain/pack/pack_validator.dart';
import 'package:explorium/src/domain/solo/solo_game_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final name in ['animals', 'objects', 'dinosaurs']) {
    test('$name has 32 distinct cards, bilingual facts and full rotation', () {
      final pack = PackDefinition.fromJson(
        jsonDecode(File('assets/packs/$name/pack.json').readAsStringSync()),
      );
      const PackValidator().validate(pack);
      for (final q in pack.questions) {
        expect(questionCaptions[q.id], isNotNull, reason: q.id);
        final path = QuestionPicture.asset(q.id);
        if (path != null) {
          expect(File(path).existsSync(), isTrue, reason: path);
        }
      }
      expect(pack.cards.length, 32);
      expect(pack.cards.map((c) => c.imageAsset).toSet().length, 32);
      for (final card in pack.cards) {
        expect(File(card.imageAsset).lengthSync(), greaterThan(100));
        for (final locale in ['fr', 'en']) {
          expect(card.fact!.values[locale], isNotEmpty);
        }
      }
      final engine = SoloGameEngine(random: Random(7));
      var previous = engine.start(pack);
      for (int i = 0; i < 20; i++) {
        final next = engine.start(pack, previous: previous);
        expect(next.boardCardIds.toSet().length, 24);
        expect({...next.boardCardIds, ...previous.boardCardIds}.length, 32);
        expect(next.secretCardId, isNot(previous.secretCardId));
        previous = next;
      }
    });
  }
}
