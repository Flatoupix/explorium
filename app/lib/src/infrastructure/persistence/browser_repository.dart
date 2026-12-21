import 'dart:convert';
import 'dart:js_interop';

import '../../domain/solo/solo_game.dart';
import '../../domain/solo/solo_game_repository.dart';

SoloGameRepository createRepository() => BrowserSave();
@JS('localStorage.getItem')
external String? readItem(String key);
@JS('localStorage.setItem')
external void writeItem(String key, String value);
@JS('localStorage.removeItem')
external void removeItem(String key);

class BrowserSave implements SoloGameRepository {
  @override
  Future<Set<String>> discoveries(String packId) async =>
      (jsonDecode(readItem('discovered:$packId') ?? '[]') as List)
          .cast<String>()
          .toSet();
  @override
  Future<void> discover(String packId, String cardId) async {
    final cards = await discoveries(packId)
      ..add(cardId);
    writeItem('discovered:$packId', jsonEncode(cards.toList()));
  }

  @override
  Future<void> save(SoloGameState state) async =>
      writeItem(state.packId, jsonEncode(state.toJson()));
  @override
  Future<void> delete(String packId) async => removeItem(packId);
  @override
  Future<SoloGameState?> loadActive(String packId) async {
    final raw = readItem(packId);
    return raw == null ? null : SoloGameState.fromJson(jsonDecode(raw));
  }
}
