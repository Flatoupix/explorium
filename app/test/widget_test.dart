import 'package:explorium/src/app/explorium_app.dart';
import 'package:explorium/src/application/solo_game_controller.dart';
import 'package:explorium/src/domain/solo/solo_game.dart';
import 'package:explorium/src/domain/solo/solo_game_repository.dart';
import 'package:explorium/src/presentation/solo/solo_game_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_pack.dart';

void main() {
  testWidgets('starts a solo expedition from the home screen', (tester) async {
    final controller = SoloGameController(
      pack: makeTestPack(cardCount: 24, boardSize: 24),
      repository: _MemorySoloGameRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(ExploriumApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Explorium'), findsOneWidget);
    final newGameButton = find.byKey(const Key('new-game'));
    await tester.ensureVisible(newGameButton);
    await tester.pumpAndSettle();
    await tester.tap(newGameButton);
    await tester.pumpAndSettle();

    expect(find.byKey(const PageStorageKey('solo-board')), findsOneWidget);
    expect(controller.state?.boardCardIds, hasLength(24));
  });

  testWidgets('a loss keeps the secret out of the result screen', (
    tester,
  ) async {
    final repository = _MemorySoloGameRepository();
    final controller = SoloGameController(
      pack: makeTestPack(),
      repository: repository,
    );
    await controller.initialize();
    await controller.startNewGame();
    final state = controller.state!;
    final secretName =
        controller.pack.cardsById[state.secretCardId]!.name.values['en']!;
    final wrongIds = state.boardCardIds
        .where((id) => id != state.secretCardId)
        .take(3);

    for (final cardId in wrongIds) {
      controller.selectCard(cardId);
      await controller.proposeSelected();
    }

    await tester.pumpWidget(
      MaterialApp(home: SoloGameScreen(controller: controller)),
    );
    await tester.pumpAndSettle();

    expect(find.text('The mystery remains…'), findsOneWidget);
    expect(find.text(secretName), findsNothing);
    expect(repository.state, isNull);
  });
}

class _MemorySoloGameRepository implements SoloGameRepository {
  SoloGameState? state;

  @override
  Future<void> delete(String packId) async => state = null;

  @override
  Future<SoloGameState?> loadActive(String packId) async => state;

  @override
  Future<void> save(SoloGameState state) async => this.state = state;
}
