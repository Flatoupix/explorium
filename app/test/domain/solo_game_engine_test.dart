import 'dart:math';

import 'package:explorium/src/domain/solo/solo_game.dart';
import 'package:explorium/src/domain/solo/solo_game_engine.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_pack.dart';

void main() {
  group('SoloGameEngine', () {
    test('starts a board with three attempts and one secret on the board', () {
      final pack = makeTestPack();
      final state = SoloGameEngine(random: Random(4)).start(pack);

      expect(state.boardCardIds, hasLength(12));
      expect(state.boardCardIds.toSet(), hasLength(12));
      expect(state.boardCardIds, contains(state.secretCardId));
      expect(state.attemptsRemaining, 3);
      expect(state.status, SoloGameStatus.playing);
    });

    test('a question automatically removes every incompatible card', () {
      final pack = makeTestPack();
      final engine = SoloGameEngine(random: Random(7));
      final state = engine.start(pack);
      final result = engine.askQuestion(
        state: state,
        pack: pack,
        questionId: 'even',
      );
      final secretAnswer =
          pack.cardsById[state.secretCardId]!.attributes['even'];

      expect(result.answer, secretAnswer);
      expect(result.eliminatedCount, greaterThan(0));
      expect(
        result.state.eliminatedCardIds,
        isNot(contains(state.secretCardId)),
      );
      for (final activeId in result.state.activeCardIds) {
        expect(pack.cardsById[activeId]!.attributes['even'], secretAnswer);
      }
      expect(
        () => engine.askQuestion(
          state: result.state,
          pack: pack,
          questionId: 'even',
        ),
        throwsStateError,
      );
    });

    test('three wrong proposals lose without eliminating the secret', () {
      final pack = makeTestPack();
      final engine = SoloGameEngine(random: Random(9));
      var state = engine.start(pack);
      final wrongIds = state.boardCardIds
          .where((id) => id != state.secretCardId)
          .take(3);

      for (final id in wrongIds) {
        state = engine.propose(state: state, cardId: id).state;
      }

      expect(state.status, SoloGameStatus.lost);
      expect(state.attemptsRemaining, 0);
      expect(state.eliminatedCardIds, isNot(contains(state.secretCardId)));
    });

    test('the correct proposal wins immediately', () {
      final pack = makeTestPack();
      final engine = SoloGameEngine(random: Random(12));
      final state = engine.start(pack);
      final result = engine.propose(state: state, cardId: state.secretCardId);

      expect(result.isCorrect, isTrue);
      expect(result.state.status, SoloGameStatus.won);
      expect(result.state.attemptsRemaining, 3);
    });
  });
}
