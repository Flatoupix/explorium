import 'solo_game.dart';

abstract interface class SoloGameRepository {
  Future<SoloGameState?> loadActive(String packId);

  Future<void> save(SoloGameState state);

  Future<void> delete(String packId);
}
