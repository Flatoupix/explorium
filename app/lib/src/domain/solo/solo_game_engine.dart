import 'dart:math';

import '../pack/pack_models.dart';
import 'solo_game.dart';

class SoloQuestionResult {
  const SoloQuestionResult({
    required this.state,
    required this.answer,
    required this.eliminatedCount,
  });

  final SoloGameState state;
  final bool answer;
  final int eliminatedCount;
}

class SoloProposalResult {
  const SoloProposalResult({required this.state, required this.isCorrect});

  final SoloGameState state;
  final bool isCorrect;
}

class SoloGameEngine {
  SoloGameEngine({Random? random}) : _random = random ?? Random.secure();

  final Random _random;

  SoloGameState start(
    PackDefinition pack, {
    DateTime? now,
    SoloGameState? previous,
  }) {
    final shuffledCardIds = pack.cards.map((card) => card.id).toList()
      ..shuffle(_random);
    final last = previous?.boardCardIds.toSet() ?? <String>{};
    final boardCardIds = [
      ...shuffledCardIds.where((id) => !last.contains(id)),
      ...shuffledCardIds.where(last.contains),
    ].take(pack.boardSize).toList()..shuffle(_random);
    final candidates = boardCardIds
        .where((id) => id != previous?.secretCardId)
        .toList();
    final timestamp = now ?? DateTime.now();

    return SoloGameState(
      id: '${timestamp.microsecondsSinceEpoch}-${_random.nextInt(1 << 20)}',
      packId: pack.id,
      packVersion: pack.version,
      boardCardIds: boardCardIds,
      secretCardId: candidates[_random.nextInt(candidates.length)],
      eliminatedCardIds: const <String>{},
      askedQuestionIds: const <String>{},
      attemptsRemaining: 3,
      status: SoloGameStatus.playing,
      updatedAt: timestamp,
    );
  }

  SoloQuestionResult askQuestion({
    required SoloGameState state,
    required PackDefinition pack,
    required String questionId,
    DateTime? now,
  }) {
    _requirePlaying(state);
    if (state.askedQuestionIds.contains(questionId)) {
      throw StateError('Question $questionId has already been asked');
    }

    final question = pack.questionsById[questionId];
    if (question == null) {
      throw ArgumentError.value(questionId, 'questionId', 'Unknown question');
    }
    final cardsById = pack.cardsById;
    final secret = cardsById[state.secretCardId];
    if (secret == null) {
      throw StateError('The secret card is not present in the pack');
    }
    final answer = secret.attributes[question.attributeId]!;
    final nextEliminated = {...state.eliminatedCardIds};
    var eliminatedCount = 0;

    for (final cardId in state.activeCardIds) {
      final card = cardsById[cardId]!;
      if (card.attributes[question.attributeId] != answer) {
        nextEliminated.add(cardId);
        eliminatedCount++;
      }
    }

    final next = state.copyWith(
      eliminatedCardIds: nextEliminated,
      askedQuestionIds: {...state.askedQuestionIds, questionId},
      updatedAt: now,
    );
    return SoloQuestionResult(
      state: next,
      answer: answer,
      eliminatedCount: eliminatedCount,
    );
  }

  SoloProposalResult propose({
    required SoloGameState state,
    required String cardId,
    DateTime? now,
  }) {
    _requirePlaying(state);
    if (!state.boardCardIds.contains(cardId) ||
        state.eliminatedCardIds.contains(cardId)) {
      throw ArgumentError.value(cardId, 'cardId', 'Card is not active');
    }

    if (cardId == state.secretCardId) {
      return SoloProposalResult(
        state: state.copyWith(status: SoloGameStatus.won, updatedAt: now),
        isCorrect: true,
      );
    }

    final attemptsRemaining = state.attemptsRemaining - 1;
    return SoloProposalResult(
      state: state.copyWith(
        eliminatedCardIds: {...state.eliminatedCardIds, cardId},
        attemptsRemaining: attemptsRemaining,
        status: attemptsRemaining == 0
            ? SoloGameStatus.lost
            : SoloGameStatus.playing,
        updatedAt: now,
      ),
      isCorrect: false,
    );
  }

  List<PackQuestion> usefulQuestions(SoloGameState state, PackDefinition pack) {
    final cardsById = pack.cardsById;
    final activeCards = state.activeCardIds
        .map((id) => cardsById[id]!)
        .toList();

    return pack.questions
        .where((question) {
          if (state.askedQuestionIds.contains(question.id)) {
            return false;
          }
          var hasYes = false;
          var hasNo = false;
          for (final card in activeCards) {
            if (card.attributes[question.attributeId]!) {
              hasYes = true;
            } else {
              hasNo = true;
            }
          }
          return hasYes && hasNo;
        })
        .toList(growable: false);
  }

  void _requirePlaying(SoloGameState state) {
    if (state.status != SoloGameStatus.playing) {
      throw StateError('The game is no longer active');
    }
  }
}
