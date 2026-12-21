import 'package:flutter/material.dart';

import '../../application/solo_game_controller.dart';
import '../../core/localization/app_strings.dart';
import '../../core/theme/explorium_theme.dart';
import '../../domain/pack/pack_models.dart';
import '../../domain/solo/solo_game.dart';

class SoloGameScreen extends StatelessWidget {
  const SoloGameScreen({super.key, required this.controller});

  final SoloGameController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final state = controller.state;
        if (state == null) {
          return const SizedBox.shrink();
        }
        if (state.status != SoloGameStatus.playing) {
          return _ResultScreen(controller: controller, state: state);
        }
        return _ActiveGame(controller: controller, state: state);
      },
    );
  }
}

class _ActiveGame extends StatelessWidget {
  const _ActiveGame({required this.controller, required this.state});

  final SoloGameController controller;
  final SoloGameState state;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final locale = Localizations.localeOf(context);
    final pack = controller.pack;
    final cardsById = pack.cardsById;
    final activeCount = state.activeCardIds.length;

    final questions = controller.usefulQuestions;
    final selected = controller.selectedCardId;
    final available = {for (final q in pack.questions) q.topic ?? 'other'};
    final topics = {
      ..._Topics.icons.keys.where(available.contains),
      ...available,
    };
    final title = pack.title.resolve(
      locale,
      fallbackLocale: pack.defaultLocale,
    );
    return Scaffold(
      backgroundColor: _deep,
      body: CustomPaint(
        painter: const _Contours(),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(7, 4, 7, 8),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(
                    color: _cream,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const BackButton(color: _cream),
                          Expanded(
                            child: Column(
                              children: [
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.explore, color: _gold, size: 17),
                                    SizedBox(width: 5),
                                    Text(
                                      'EXPLORIUM',
                                      style: TextStyle(
                                        letterSpacing: 3,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 28,
                                      height: 1.1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: strings.history,
                            icon: const Icon(
                              Icons.history_rounded,
                              color: _cream,
                              size: 29,
                            ),
                            onPressed: () => _history(context),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 4,
                        ),
                        child: MediaQuery.withClampedTextScaling(
                          maxScaleFactor: 1.15,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: FittedBox(
                                  alignment: Alignment.centerLeft,
                                  fit: BoxFit.scaleDown,
                                  child: Text(strings.remaining(activeCount)),
                                ),
                              ),
                              const Expanded(
                                child: Divider(
                                  indent: 8,
                                  endIndent: 8,
                                  color: _gold,
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: FittedBox(
                                  alignment: Alignment.centerRight,
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    strings.attempts(state.attemptsRemaining),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                              for (int i = 0; i < 3; i++)
                                Icon(
                                  Icons.diamond,
                                  size: 15,
                                  color: i < state.attemptsRemaining
                                      ? _gold
                                      : Colors.white24,
                                ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, box) {
                            final largeText =
                                MediaQuery.textScalerOf(context).scale(12) > 16;
                            final columns = largeText
                                ? 2
                                : box.maxWidth > box.maxHeight * 1.25
                                ? 6
                                : 4;
                            final rows = (state.boardCardIds.length / columns)
                                .ceil();
                            final width =
                                (box.maxWidth - 5 * (columns - 1)) / columns;
                            final height =
                                ((box.maxHeight - 5 * (rows - 1)) / rows).clamp(
                                  width * .60,
                                  width * 1.17,
                                );
                            return GridView.builder(
                              key: const PageStorageKey('solo-board'),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    mainAxisSpacing: 5,
                                    crossAxisSpacing: 5,
                                    mainAxisExtent: height,
                                  ),
                              itemCount: state.boardCardIds.length,
                              itemBuilder: (context, index) {
                                final card =
                                    cardsById[state.boardCardIds[index]]!;
                                return _Specimen(
                                  card: card,
                                  name: card.name.resolve(
                                    locale,
                                    fallbackLocale: pack.defaultLocale,
                                  ),
                                  eliminated: state.eliminatedCardIds.contains(
                                    card.id,
                                  ),
                                  selected: selected == card.id,
                                  onTap: controller.isBusy
                                      ? null
                                      : () {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).removeCurrentSnackBar();
                                          controller.selectCard(card.id);
                                        },
                                );
                              },
                            );
                          },
                        ),
                      ),
                      if (selected != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              IconButton(
                                tooltip: strings.cancel,
                                onPressed: () =>
                                    controller.selectCard(selected),
                                icon: const Icon(Icons.close, color: _cream),
                              ),
                              Expanded(
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: _gold,
                                    foregroundColor: _deep,
                                  ),
                                  onPressed: controller.isBusy
                                      ? null
                                      : () => _propose(context),
                                  icon: const Icon(Icons.check_circle_outline),
                                  label: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      '${strings.propose} · ${cardsById[selected]!.name.resolve(locale, fallbackLocale: pack.defaultLocale)}',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else if (questions.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Text(strings.chooseCard),
                        )
                      else ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Divider(color: _gold, endIndent: 12),
                              ),
                              Flexible(
                                flex: 3,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    strings.askQuestion,
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Divider(color: _gold, indent: 12),
                              ),
                            ],
                          ),
                        ),
                        _Topics(
                          topics: topics,
                          questions: questions,
                          onAsk: controller.isBusy
                              ? null
                              : (group) => _askQuestion(context, group),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _history(BuildContext context) {
    final strings = AppStrings.of(context);
    final pack = controller.pack;
    final answers = pack.cardsById[state.secretCardId]!.attributes;
    final byId = pack.questionsById;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                strings.history,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            if (state.askedQuestionIds.isEmpty)
              ListTile(title: Text(strings.emptyHistory)),
            for (final id in state.askedQuestionIds)
              if (byId[id] case final q?)
                ListTile(
                  title: Text(
                    q.label.resolve(
                      strings.locale,
                      fallbackLocale: pack.defaultLocale,
                    ),
                  ),
                  trailing: Text(strings.answer(answers[q.attributeId]!)),
                ),
          ],
        ),
      ),
    );
  }

  Future<void> _askQuestion(
    BuildContext context,
    List<PackQuestion> questions,
  ) async {
    final strings = AppStrings.of(context);
    final locale = Localizations.localeOf(context);
    if (questions.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.noUsefulQuestion)));
      return;
    }

    final questionId = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.72,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                  child: Text(
                    strings.chooseQuestion,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
                    itemCount: questions.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      return ListTile(
                        minVerticalPadding: 14,
                        leading: const Icon(Icons.help_outline_rounded),
                        title: Text(
                          question.label.resolve(
                            locale,
                            fallbackLocale: controller.pack.defaultLocale,
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.pop(context, question.id),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (questionId == null || !context.mounted) {
      return;
    }
    final result = await controller.askQuestion(questionId);
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${strings.answer(result.answer)} · '
          '${strings.eliminated(result.eliminatedCount)}',
        ),
      ),
    );
  }

  Future<void> _propose(BuildContext context) async {
    final selectedId = controller.selectedCardId;
    final strings = AppStrings.of(context);
    if (selectedId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.selectCardFirst)));
      return;
    }
    final locale = Localizations.localeOf(context);
    final selectedCard = controller.pack.cardsById[selectedId]!;
    final selectedName = selectedCard.name.resolve(
      locale,
      fallbackLocale: controller.pack.defaultLocale,
    );
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(strings.confirmProposal),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(selectedCard.imageAsset),
            ),
            const SizedBox(height: 10),
            Text(selectedName, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(strings.proposalWarning(state.attemptsRemaining)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.confirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    final result = await controller.proposeSelected();
    if (!result.isCorrect &&
        result.state.status == SoloGameStatus.playing &&
        context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.wrongProposal)));
    }
  }
}

const _deep = Color(0xff003d40);
const _cream = Color(0xfffff1d5);
const _gold = Color(0xffffbf49);

class _Contours extends CustomPainter {
  const _Contours();
  @override
  void paint(Canvas canvas, Size size) {
    final pen = Paint()
      ..color = const Color(0x1918e3bf)
      ..style = PaintingStyle.stroke;
    for (final center in [Offset.zero, size.bottomRight(Offset.zero)]) {
      for (double radius = 26; radius < size.width; radius += 14) {
        canvas.drawOval(
          Rect.fromCenter(
            center: center,
            width: radius * 1.6,
            height: radius * 2.7,
          ),
          pen,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_Contours oldDelegate) => false;
}

class _Topics extends StatelessWidget {
  const _Topics({
    required this.topics,
    required this.questions,
    required this.onAsk,
  });
  final Set<String> topics;
  final List<PackQuestion> questions;
  final ValueChanged<List<PackQuestion>>? onAsk;
  static const icons = {
    'diet': '🌿',
    'size': '📏',
    'legs': '🐾',
    'head': '🦖',
    'body': '🦕',
    'period': '🐚',
  };
  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return LayoutBuilder(
      builder: (context, box) {
        final columns = topics.length.clamp(1, 3);
        final width = (box.maxWidth - 6 * (columns - 1)) / columns;
        return Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final id in topics)
              Builder(
                builder: (context) {
                  final group = questions
                      .where((q) => (q.topic ?? 'other') == id)
                      .toList();
                  return SizedBox(
                    width: width,
                    height: box.maxWidth > 540 ? 64 : 48,
                    child: FilledButton(
                      key: ValueKey('topic-$id'),
                      style: FilledButton.styleFrom(
                        backgroundColor: _cream,
                        foregroundColor: _deep,
                        disabledBackgroundColor: Colors.white24,
                        disabledForegroundColor: Colors.white60,
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      onPressed: group.isEmpty || onAsk == null
                          ? null
                          : () => onAsk!(group),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          children: [
                            ExcludeSemantics(
                              child: Text(
                                icons[id] ?? '🔎',
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              strings.topic(id),
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }
}

class _Specimen extends StatelessWidget {
  const _Specimen({
    required this.card,
    required this.name,
    required this.eliminated,
    required this.selected,
    required this.onTap,
  });
  final PackCard card;
  final String name;
  final bool eliminated, selected;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 280);
    return Semantics(
      label: eliminated ? '$name ${strings.eliminatedLabel}' : name,
      selected: selected,
      enabled: !eliminated,
      button: true,
      excludeSemantics: true,
      onTap: eliminated ? null : onTap,
      child: AnimatedOpacity(
        duration: duration,
        opacity: eliminated ? 0.43 : 1,
        child: AnimatedScale(
          duration: duration,
          scale: eliminated ? 0.93 : 1,
          child: Material(
            color: selected ? _gold : const Color(0xff002c30),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(11),
              side: BorderSide(
                color: selected ? _gold : _cream,
                width: selected ? 3 : 1.4,
              ),
            ),
            child: InkWell(
              onTap: eliminated ? null : onTap,
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          card.imageAsset,
                          fit: BoxFit.cover,
                          alignment: Alignment.centerRight,
                          color: eliminated ? Colors.grey : null,
                          colorBlendMode: eliminated
                              ? BlendMode.saturation
                              : null,
                        ),
                        if (eliminated)
                          const Center(
                            child: Icon(
                              Icons.close_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          )
                        else if (selected)
                          const Align(
                            alignment: Alignment.topRight,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: _gold,
                              child: Icon(Icons.check, size: 18, color: _deep),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 3,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        name,
                        maxLines: 1,
                        style: TextStyle(
                          height: 1.05,
                          fontWeight: FontWeight.w900,
                          color: selected ? _deep : _cream,
                          fontSize: MediaQuery.sizeOf(context).width > 540
                              ? 18
                              : 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultScreen extends StatelessWidget {
  const _ResultScreen({required this.controller, required this.state});

  final SoloGameController controller;
  final SoloGameState state;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final won = state.status == SoloGameStatus.won;
    final selectedId = won ? controller.selectedCardId : null;
    final winningCard = selectedId == null
        ? null
        : controller.pack.cardsById[selectedId];
    final locale = Localizations.localeOf(context);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AspectRatio(
                    aspectRatio: 1.51,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: won ? .75 : 1, end: 1),
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 500),
                      curve: Curves.easeOutBack,
                      builder: (context, value, child) =>
                          Transform.scale(scale: value, child: child),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              won && winningCard != null
                                  ? winningCard.imageAsset
                                  : controller.pack.coverImage,
                              fit: BoxFit.cover,
                              color: won ? null : ExploriumTheme.midnight,
                              colorBlendMode: won ? null : BlendMode.saturation,
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: won
                                    ? Colors.transparent
                                    : ExploriumTheme.midnight.withValues(
                                        alpha: 0.62,
                                      ),
                              ),
                            ),
                            Align(
                              alignment: won
                                  ? Alignment.bottomRight
                                  : Alignment.center,
                              child: Icon(
                                won
                                    ? Icons.emoji_events_outlined
                                    : Icons.help_outline,
                                size: won ? 40 : 78,
                                color: ExploriumTheme.ivory,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    won ? strings.victory : strings.defeat,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  if (won && winningCard != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      winningCard.name.resolve(
                        locale,
                        fallbackLocale: controller.pack.defaultLocale,
                      ),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(
                    won ? strings.victoryBody : strings.defeatBody,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (winningCard != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 6,
                        children: [
                          for (final q in controller.pack.questions)
                            if (winningCard.attributes[q.attributeId] == true)
                              Chip(
                                label: Text(
                                  strings.trait(
                                    q.id,
                                    q.label.resolve(
                                      locale,
                                      fallbackLocale:
                                          controller.pack.defaultLocale,
                                    ),
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 30),
                  FilledButton.icon(
                    onPressed: controller.isBusy
                        ? null
                        : () => controller.startNewGame(),
                    icon: const Icon(Icons.replay_rounded),
                    label: Text(strings.playAgain),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Navigator.maybePop(context),
                    child: Text(strings.backToCamp),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
