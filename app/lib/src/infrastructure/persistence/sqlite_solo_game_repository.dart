import 'dart:convert';

import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

import '../../domain/solo/solo_game.dart';
import '../../domain/solo/solo_game_repository.dart';

SoloGameRepository createRepository() => SqliteSoloGameRepository();

class SqliteSoloGameRepository implements SoloGameRepository {
  SqliteSoloGameRepository({Future<Database> Function()? openDatabase})
    : _openDatabase = openDatabase ?? _openDefaultDatabase;

  final Future<Database> Function() _openDatabase;
  Database? _database;

  static const _collection =
      'CREATE TABLE discoveries(pack TEXT, card TEXT, PRIMARY KEY(pack,card))';

  @override
  Future<Set<String>> discoveries(String packId) async {
    final rows = await (await _db).query(
      'discoveries',
      where: 'pack = ?',
      whereArgs: [packId],
    );
    return rows.map((row) => row['card'] as String).toSet();
  }

  @override
  Future<void> discover(String packId, String cardId) async {
    await (await _db).insert('discoveries', {
      'pack': packId,
      'card': cardId,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  static Future<Database> _openDefaultDatabase() async {
    final databasesPath = await getDatabasesPath();
    return openDatabase(
      path.join(databasesPath, 'explorium.db'),
      version: 2,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) await db.execute(_collection);
      },
      onCreate: (database, _) async {
        await database.execute(_collection);
        await database.execute('''
          CREATE TABLE solo_sessions(
            pack_id TEXT PRIMARY KEY,
            state_json TEXT NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<Database> get _db async => _database ??= await _openDatabase();

  @override
  Future<SoloGameState?> loadActive(String packId) async {
    final rows = await (await _db).query(
      'solo_sessions',
      columns: ['state_json'],
      where: 'pack_id = ?',
      whereArgs: [packId],
      limit: 1,
    );
    if (rows.isEmpty) {
      return null;
    }
    final json =
        jsonDecode(rows.single['state_json']! as String)!
            as Map<String, dynamic>;
    final state = SoloGameState.fromJson(json);
    return state.status == SoloGameStatus.playing ? state : null;
  }

  @override
  Future<void> save(SoloGameState state) async {
    await (await _db).insert('solo_sessions', {
      'pack_id': state.packId,
      'state_json': jsonEncode(state.toJson()),
      'updated_at': state.updatedAt.millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> delete(String packId) async {
    await (await _db).delete(
      'solo_sessions',
      where: 'pack_id = ?',
      whereArgs: [packId],
    );
  }
}
