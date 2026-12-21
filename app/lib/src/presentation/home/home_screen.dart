import 'package:flutter/material.dart';
import '../../application/solo_game_controller.dart';
import '../../core/localization/app_strings.dart';
import '../solo/solo_game_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    this.others = const [],
  });
  final SoloGameController controller;
  final List<SoloGameController> others;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late SoloGameController controller = widget.controller;
  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final fr = strings.locale.languageCode == 'fr';
    final packs = [widget.controller, ...widget.others];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: AnimatedBuilder(
                animation: controller,
                builder: (context, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.explore_rounded,
                            size: 38,
                            color: Color(0xff04b7c9),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              strings.appName,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.w900),
                            ),
                          ),
                          IconButton.filledTonal(
                            tooltip: fr ? 'Comment jouer' : 'How to play',
                            onPressed: () => _guide(context, fr),
                            icon: const Icon(Icons.question_mark_rounded),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        fr ? 'Choisis ton pack' : 'Choose a pack',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      for (final c in packs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Semantics(
                            selected: c == controller,
                            button: true,
                            child: Material(
                              color: c == controller
                                  ? const Color(0xffd9f6fc)
                                  : Theme.of(
                                      context,
                                    ).colorScheme.surfaceContainerHigh,
                              clipBehavior: Clip.antiAlias,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(22),
                                side: BorderSide(
                                  width: 3,
                                  color: c == controller
                                      ? const Color(0xff09b2c7)
                                      : Colors.transparent,
                                ),
                              ),
                              child: InkWell(
                                onTap: controller.isBusy
                                    ? null
                                    : () => setState(() => controller = c),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Image.asset(
                                          c.pack.cards.first.imageAsset,
                                          width: 76,
                                          height: 76,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              c.pack.title.resolve(
                                                strings.locale,
                                                fallbackLocale:
                                                    c.pack.defaultLocale,
                                              ),
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w900,
                                                color: c == controller
                                                    ? const Color(0xff133749)
                                                    : null,
                                              ),
                                            ),
                                            Text(
                                              c.hasSavedGame
                                                  ? (fr
                                                        ? 'Partie en cours'
                                                        : 'In progress')
                                                  : '${c.pack.cards.length} ${fr ? "cartes" : "cards"}',
                                              style: TextStyle(
                                                color: c == controller
                                                    ? const Color(0xff305566)
                                                    : null,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        c == controller
                                            ? Icons.check_circle
                                            : Icons.circle_outlined,
                                        color: c == controller
                                            ? const Color(0xff008ba1)
                                            : Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      if (controller.hasSavedGame) ...[
                        FilledButton.icon(
                          key: const Key('resume-game'),
                          onPressed: controller.isBusy
                              ? null
                              : () => _open(context),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: Text(strings.resumeGame),
                        ),
                        const SizedBox(height: 8),
                      ],
                      FilledButton.icon(
                        key: const Key('new-game'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xff624780),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 56),
                        ),
                        onPressed: controller.isBusy
                            ? null
                            : () async {
                                if (controller.hasSavedGame) {
                                  final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text(
                                        fr
                                            ? 'Remplacer cette partie ?'
                                            : 'Replace this game?',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(ctx, false),
                                          child: Text(strings.cancel),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(ctx, true),
                                          child: Text(strings.confirm),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (ok != true || !context.mounted) return;
                                }
                                await controller.startNewGame();
                                if (context.mounted) await _open(context);
                              },
                        icon: const Icon(Icons.shuffle),
                        label: Text(strings.newGame),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => _collection(context, fr),
                        icon: const Icon(Icons.collections_bookmark_outlined),
                        label: Text(
                          '${fr ? "Mes découvertes" : "My discoveries"} · ${controller.discoveredIds.length}/${controller.pack.cards.length}',
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) => Navigator.of(context).push<void>(
    MaterialPageRoute(builder: (_) => SoloGameScreen(controller: controller)),
  );
  void _collection(BuildContext context, bool fr) {
    final pack = controller.pack;
    final locale = Localizations.localeOf(context);
    final ids = controller.discoveredIds;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * .75,
          ),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
            children: [
              Text(
                pack.title.resolve(locale, fallbackLocale: pack.defaultLocale),
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
              if (ids.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  child: Text(
                    fr
                        ? 'Trouve une carte mystère pour ajouter sa fiche ici.'
                        : 'Solve a mystery to save its fact here.',
                  ),
                ),
              for (final card in pack.cards)
                if (ids.contains(card.id))
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              card.imageAsset,
                              width: 82,
                              height: 82,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card.name.resolve(
                                    locale,
                                    fallbackLocale: pack.defaultLocale,
                                  ),
                                  style: Theme.of(ctx).textTheme.titleMedium,
                                ),
                                Text(
                                  card.fact?.resolve(
                                        locale,
                                        fallbackLocale: pack.defaultLocale,
                                      ) ??
                                      '',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  void _guide(BuildContext context, bool fr) {
    int index = 0;
    final steps = fr
        ? [
            'Choisis un pack. Le jeu y cache une carte mystère parmi les 24 cartes du plateau.',
            'Touche une catégorie puis une question pour obtenir un indice.',
            'Les cartes incompatibles se retournent. Lis la réponse et touche « Continuer ».',
            'Touche une carte et confirme ta proposition. Tu as trois essais pour découvrir son secret !',
          ]
        : [
            'Pick a pack. The game hides a mystery card among the 24 cards on the board.',
            'Tap a category and choose a question for a clue.',
            'Incompatible cards turn over. Read the answer and tap Continue.',
            'Tap a card and confirm your guess. You have three tries to unlock its fact!',
          ];
    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          scrollable: true,
          title: Text(fr ? 'Comment jouer' : 'How to play'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  controller.pack.cards[index].imageAsset,
                  height: 138,
                  width: 138,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 14),
              Text(steps[index], textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 4; i++)
                    Icon(
                      Icons.circle,
                      size: 14,
                      color: i == index ? Colors.cyan : Colors.grey,
                    ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: index == 0 ? null : () => update(() => index--),
              icon: const Icon(Icons.arrow_back),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
            IconButton(
              onPressed: index == 3 ? null : () => update(() => index++),
              icon: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
