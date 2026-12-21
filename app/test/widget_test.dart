import 'package:explorium/src/infrastructure/pack/asset_pack_repository.dart';
import 'package:explorium/src/app/explorium_app.dart';
import 'package:explorium/src/application/solo_game_controller.dart';
import 'package:explorium/src/domain/solo/solo_game.dart';
import 'package:explorium/src/domain/solo/solo_game_repository.dart';
import 'package:explorium/src/presentation/solo/solo_game_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_pack.dart';

void main() {
  testWidgets('dinosaur board, history after resume and confirmed discovery', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final pack = await AssetPackRepository().load(
      'assets/packs/dinosaurs/pack.json',
    );
    final repo = _MemorySoloGameRepository();
    final controller = SoloGameController(pack: pack, repository: repo);
    await controller.startNewGame();
    for (final size in [
      const Size(320, 568),
      const Size(768, 1024),
      const Size(390, 844),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(
        MaterialApp(home: SoloGameScreen(controller: controller)),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final grid = tester.widget<GridView>(find.byType(GridView));
      expect(grid.semanticChildCount, 24);
      expect(
        tester.getBottomLeft(find.byType(Image).last).dy,
        lessThan(tester.getTopLeft(find.text('Ask a question')).dy),
      );
      expect(find.byKey(const ValueKey('topic-diet')), findsOneWidget);
    }
    for (final id in controller.state!.boardCardIds) {
      expect(
        find.text(pack.cardsById[id]!.name.values['en']!).hitTestable(),
        findsOneWidget,
      );
    }
    final q = controller.usefulQuestions.first;
    await tester.tap(find.byKey(ValueKey('topic-${q.topic}')));
    await tester.pumpAndSettle();
    final label = q.label.values['en']!;
    await tester.tap(find.byKey(ValueKey('question-${q.id}')));
    await tester.pumpAndSettle();
    expect(controller.state!.eliminatedCardIds, isNotEmpty);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    final resumed = SoloGameController(pack: pack, repository: repo);
    await resumed.initialize();
    await tester.pumpWidget(
      MaterialApp(home: SoloGameScreen(controller: resumed)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('History'));
    await tester.pumpAndSettle();
    expect(find.text(label), findsOneWidget);
    await tester.tapAt(const Offset(20, 30));
    await tester.pumpAndSettle();
    final secret = pack.cardsById[resumed.state!.secretCardId]!;
    await tester.tap(find.text(secret.name.values['en']!));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Guess ·'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Specimen identified!'), findsOneWidget);
    expect(find.byType(Chip), findsWidgets);
    expect(find.text(secret.fact!.values['en']!), findsOneWidget);
    final afterWin = SoloGameController(pack: pack, repository: repo);
    await afterWin.initialize();
    expect(afterWin.discoveredIds, {secret.id});
  });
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
  final found = <String, Set<String>>{};
  @override
  Future<Set<String>> discoveries(String packId) async => {...?found[packId]};
  @override
  Future<void> discover(String packId, String cardId) async {
    (found[packId] ??= {}).add(cardId);
  }

  SoloGameState? state;

  @override
  Future<void> delete(String packId) async => state = null;

  @override
  Future<SoloGameState?> loadActive(String packId) async => state;

  @override
  Future<void> save(SoloGameState state) async => this.state = state;
}
