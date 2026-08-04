import 'package:flutter/material.dart';

import '../../application/solo_game_controller.dart';
import '../../core/localization/app_strings.dart';
import '../../core/theme/explorium_theme.dart';
import '../solo/solo_game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final SoloGameController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final strings = AppStrings.of(context);
        final locale = Localizations.localeOf(context);
        final pack = controller.pack;
        return Scaffold(
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: ExploriumTheme.midnight,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Icon(
                                  Icons.explore_outlined,
                                  color: ExploriumTheme.ivory,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    strings.appName,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  Text(
                                    strings.soloExpedition,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 26),
                          _PackHero(
                            coverImage: pack.coverImage,
                            title: pack.title.resolve(
                              locale,
                              fallbackLocale: pack.defaultLocale,
                            ),
                            description: pack.description.resolve(
                              locale,
                              fallbackLocale: pack.defaultLocale,
                            ),
                            developmentLabel: strings.developmentPack,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            strings.tagline,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            strings.howToPlay,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Chip(
                                avatar: const Icon(
                                  Icons.grid_view_rounded,
                                  size: 18,
                                ),
                                label: Text(strings.cardsOnBoard),
                              ),
                              Chip(
                                avatar: const Icon(
                                  Icons.favorite_outline,
                                  size: 18,
                                ),
                                label: Text(strings.attempts(3)),
                              ),
                              const Chip(
                                avatar: Icon(Icons.translate, size: 18),
                                label: Text('FR · EN'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          if (controller.hasSavedGame) ...[
                            FilledButton.icon(
                              key: const Key('resume-game'),
                              onPressed: controller.isBusy
                                  ? null
                                  : () => _openGame(context),
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: Text(strings.resumeGame),
                            ),
                            const SizedBox(height: 12),
                          ],
                          OutlinedButton.icon(
                            key: const Key('new-game'),
                            onPressed: controller.isBusy
                                ? null
                                : () => _startNewGame(context),
                            icon: const Icon(Icons.add_rounded),
                            label: Text(strings.newGame),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _startNewGame(BuildContext context) async {
    await controller.startNewGame();
    if (context.mounted) {
      await _openGame(context);
    }
  }

  Future<void> _openGame(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => SoloGameScreen(controller: controller)),
    );
  }
}

class _PackHero extends StatelessWidget {
  const _PackHero({
    required this.coverImage,
    required this.title,
    required this.description,
    required this.developmentLabel,
  });

  final String coverImage;
  final String title;
  final String description;
  final String developmentLabel;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.18,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(coverImage, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xE6102A43)],
                  stops: [0.25, 1],
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: ExploriumTheme.amber,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      developmentLabel.toUpperCase(),
                      style: const TextStyle(
                        color: ExploriumTheme.midnight,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: ExploriumTheme.ivory,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ExploriumTheme.ivory,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
