import 'package:flutter/foundation.dart';

import '../domain/pack/pack_models.dart';
import '../domain/solo/solo_game.dart';
import '../domain/solo/solo_game_engine.dart';
import '../domain/solo/solo_game_repository.dart';

class SoloGameController extends ChangeNotifier {
  SoloGameController({
    required this.pack,
    required this.repository,
    SoloGameEngine? engine,
  }) : _engine = engine ?? SoloGameEngine();

  final PackDefinition pack;
  final SoloGameRepository repository;
  final SoloGameEngine _engine;

  Set<String> _discovered = {};
  Set<String> get discoveredIds => Set.unmodifiable(_discovered);
  SoloGameState? _state;
  String? _selectedCardId;
  bool _isBusy = false;

  SoloGameState? get state => _state;
  String? get selectedCardId => _selectedCardId;
  bool get isBusy => _isBusy;
  bool get hasSavedGame => _state?.status == SoloGameStatus.playing;
  bool get hasGame => _state != null;

  List<PackQuestion> get usefulQuestions {
    final current = _state;
    if (current == null || current.status != SoloGameStatus.playing) {
      return const [];
    }
    return _engine.usefulQuestions(current, pack);
  }

  Future<void> initialize() async {
    _setBusy(true);
    try {
      _discovered = await repository.discoveries(pack.id);
      final saved = await repository.loadActive(pack.id);
      if (saved != null && saved.packVersion == pack.version) {
        _state = saved;
      } else if (saved != null) {
        await repository.delete(pack.id);
      }
    } finally {
      _setBusy(false);
    }
  }

  Future<void> startNewGame() async {
    _setBusy(true);
    try {
      _state = _engine.start(pack, previous: _state);
      _selectedCardId = null;
      await repository.save(_state!);
    } finally {
      _setBusy(false);
    }
  }

  void selectCard(String cardId) {
    final current = _state;
    if (current == null ||
        current.status != SoloGameStatus.playing ||
        current.eliminatedCardIds.contains(cardId)) {
      return;
    }
    _selectedCardId = _selectedCardId == cardId ? null : cardId;
    notifyListeners();
  }

  Future<SoloQuestionResult> askQuestion(String questionId) async {
    final current = _state;
    if (current == null) {
      throw StateError('No game has started');
    }
    _setBusy(true);
    try {
      final result = _engine.askQuestion(
        state: current,
        pack: pack,
        questionId: questionId,
      );
      _state = result.state;
      if (_state!.eliminatedCardIds.contains(_selectedCardId)) {
        _selectedCardId = null;
      }
      await repository.save(_state!);
      return result;
    } finally {
      _setBusy(false);
    }
  }

  Future<SoloProposalResult> proposeSelected() async {
    final current = _state;
    final selected = _selectedCardId;
    if (current == null || selected == null) {
      throw StateError('Select an active card first');
    }
    _setBusy(true);
    try {
      final result = _engine.propose(state: current, cardId: selected);
      _state = result.state;
      if (result.isCorrect) {
        await repository.discover(pack.id, selected);
        _discovered.add(selected);
      }
      if (!result.isCorrect) {
        _selectedCardId = null;
      }
      if (_state!.status == SoloGameStatus.playing) {
        await repository.save(_state!);
      } else {
        await repository.delete(pack.id);
      }
      return result;
    } finally {
      _setBusy(false);
    }
  }

  Future<void> discardGame() async {
    _setBusy(true);
    try {
      await repository.delete(pack.id);
      _state = null;
      _selectedCardId = null;
    } finally {
      _setBusy(false);
    }
  }

  void _setBusy(bool value) {
    _isBusy = value;
    notifyListeners();
  }
}
