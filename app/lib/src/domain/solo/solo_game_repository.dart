import 'solo_game.dart';

abstract interface class SoloGameRepository {
  Future<SoloGameState?> loadActive(String packId);

  Future<void> save(SoloGameState state);

  Future<Set<String>> discoveries(String packId);
  Future<void> discover(String packId, String cardId);
  Future<void> delete(String packId);
}
