import 'dart:math';

import 'package:explorium/src/domain/solo/solo_game.dart';
import 'package:explorium/src/domain/solo/solo_game_engine.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_pack.dart';

void main() {
  test('a solo game survives a persistence round trip', () {
    final pack = makeTestPack();
    final engine = SoloGameEngine(random: Random(21));
    final asked = engine
        .askQuestion(state: engine.start(pack), pack: pack, questionId: 'upper')
        .state;

    final restored = SoloGameState.fromJson(asked.toJson());

    expect(restored.id, asked.id);
    expect(restored.secretCardId, asked.secretCardId);
    expect(restored.boardCardIds, asked.boardCardIds);
    expect(restored.eliminatedCardIds, asked.eliminatedCardIds);
    expect(restored.askedQuestionIds, {'upper'});
    expect(restored.status, SoloGameStatus.playing);
  });
}
