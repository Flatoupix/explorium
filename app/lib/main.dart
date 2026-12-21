import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/app/explorium_app.dart';
import 'src/application/solo_game_controller.dart';
import 'src/infrastructure/pack/asset_pack_repository.dart';
import 'src/infrastructure/persistence/sqlite_solo_game_repository.dart'
    if (dart.library.js_interop) 'src/infrastructure/persistence/browser_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const ExploriumBootstrap());
}

class ExploriumBootstrap extends StatefulWidget {
  const ExploriumBootstrap({super.key});

  @override
  State<ExploriumBootstrap> createState() => _ExploriumBootstrapState();
}

class _ExploriumBootstrapState extends State<ExploriumBootstrap> {
  late final Future<List<SoloGameController>> _controllers = _initialize();

  Future<List<SoloGameController>> _initialize() async {
    final repository = createRepository();
    final list = <SoloGameController>[];
    for (final id in ['animals', 'dinosaurs', 'objects']) {
      final pack = await AssetPackRepository().load(
        'assets/packs/$id/pack.json',
      );
      final controller = SoloGameController(pack: pack, repository: repository);
      await controller.initialize();
      list.add(controller);
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SoloGameController>>(
      future: _controllers,
      builder: (context, snapshot) {
        return ExploriumApp(
          controller: snapshot.data?.first,
          others: snapshot.data?.skip(1).toList() ?? const [],
          initializationError: snapshot.hasError ? snapshot.error : null,
        );
      },
    );
  }
}
