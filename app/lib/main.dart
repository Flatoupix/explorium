import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/app/explorium_app.dart';
import 'src/application/solo_game_controller.dart';
import 'src/infrastructure/pack/asset_pack_repository.dart';
import 'src/infrastructure/persistence/sqlite_solo_game_repository.dart';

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
  late final Future<SoloGameController> _controller = _initialize();

  Future<SoloGameController> _initialize() async {
    final pack = await AssetPackRepository().load(
      'assets/packs/dinosaurs/pack.json',
    );
    final controller = SoloGameController(
      pack: pack,
      repository: SqliteSoloGameRepository(),
    );
    await controller.initialize();
    return controller;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SoloGameController>(
      future: _controller,
      builder: (context, snapshot) {
        return ExploriumApp(
          controller: snapshot.data,
          initializationError: snapshot.hasError ? snapshot.error : null,
        );
      },
    );
  }
}
