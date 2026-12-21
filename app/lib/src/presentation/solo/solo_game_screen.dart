import 'package:flutter/material.dart';
import 'question_picture.dart';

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

class _ActiveGame extends StatefulWidget {
  const _ActiveGame({required this.controller, required this.state});

  final SoloGameController controller;
  final SoloGameState state;

  @override
  State<_ActiveGame> createState() => _ActiveGameState();
}

class _ActiveGameState extends State<_ActiveGame> {
  SoloGameController get controller => widget.controller;
  SoloGameState get state => widget.state;
  String? feedback;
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
      backgroundColor: switch (pack.id.split('.').last) {
        'objects' => const Color(0xffc6b5f7),
        'animals' => const Color(0xffffa786),
        _ => const Color(0xff80d9ea),
      },
      body: CustomPaint(
        painter: const _Contours(),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: (MediaQuery.sizeOf(context).height * .62).clamp(
                  390,
                  760,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(7, 4, 7, 8),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(
                    color: _deep,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const BackButton(color: _deep),
                          Expanded(
                            child: Column(
                              children: [
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.explore, color: _deep, size: 17),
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
                              color: _deep,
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
                                  color: _deep,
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
                                      ? _deep
                                      : Colors.black26,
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
                                  width * .67,
                                  width * 1.24,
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
                                  onTap: controller.isBusy || feedback != null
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
                      if (feedback != null)
                        SizedBox(
                          height: 136,
                          child: Center(
                            child: Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: SingleChildScrollView(
                                        child: Text(
                                          feedback!,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: _deep,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    FilledButton(
                                      onPressed: () =>
                                          setState(() => feedback = null),
                                      child: Text(
                                        locale.languageCode == 'fr'
                                            ? 'Continuer'
                                            : 'Continue',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      else if (selected != null)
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
                                child: Divider(color: _deep, endIndent: 12),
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
                                child: Divider(color: _deep, indent: 12),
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

    final topic = questions.first.topic ?? 'other';
    final questionId = await showDialog<String>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: const Color(0xffeef5fc),
        insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 24),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      strings.topic(topic).toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xff26364a),
                        fontWeight: FontWeight.w900,
                        fontSize: 21,
                      ),
                    ),
                  ),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xffbd5454),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(ctx),
                    tooltip: MaterialLocalizations.of(ctx).closeButtonTooltip,
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: 440,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final wide =
                        box.maxWidth >= 252 &&
                        MediaQuery.textScalerOf(context).scale(14) < 20;
                    return Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 12,
                      children: [
                        for (final q in questions)
                          SizedBox(
                            width: wide
                                ? (box.maxWidth - 10) / 2
                                : box.maxWidth,
                            child: _QuestionChoice(
                              question: q,
                              locale: locale,
                              fallback: controller.pack.defaultLocale,
                              onTap: () => Navigator.pop(ctx, q.id),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
    if (questionId == null || !context.mounted) {
      return;
    }
    final result = await controller.askQuestion(questionId);
    if (!context.mounted) {
      return;
    }
    final question = controller.pack.questionsById[questionId]!.label.resolve(
      locale,
      fallbackLocale: controller.pack.defaultLocale,
    );
    setState(
      () => feedback =
          '$question\n${strings.answer(result.answer)} ! · ${strings.eliminated(result.eliminatedCount)}',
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
    'diet': Icons.eco,
    'size': Icons.straighten,
    'legs': Icons.pets,
    'head': Icons.face,
    'body': Icons.accessibility_new,
    'period': Icons.schedule,
    'habitat': Icons.landscape,
    'family': Icons.hub,
    'pattern': Icons.grain,
    'color': Icons.palette,
    'use': Icons.category,
    'action': Icons.bolt,
    'parts': Icons.extension,
    'shape': Icons.interests,
    'material': Icons.layers,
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
                        disabledBackgroundColor: Colors.white38,
                        disabledForegroundColor: Colors.black45,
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
                            Icon(
                              icons[id] ?? Icons.search,
                              color: group.isEmpty
                                  ? null
                                  : const Color(0xff327399),
                              size: 24,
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
              child: eliminated
                  ? const Center(
                      child: Icon(
                        Icons.close_rounded,
                        size: 30,
                        color: Colors.white70,
                      ),
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: SizedBox.expand(
                            child: Image.asset(
                              card.imageAsset,
                              fit: BoxFit.contain,
                            ),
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
                    aspectRatio: 1.25,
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
                              fit: won ? BoxFit.contain : BoxFit.cover,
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
                    won
                        ? winningCard?.fact?.resolve(
                                locale,
                                fallbackLocale: controller.pack.defaultLocale,
                              ) ??
                              strings.victoryBody
                        : strings.defeatBody,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (winningCard != null &&
                      controller.pack.id.endsWith(".dinosaurs"))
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

class _QuestionChoice extends StatelessWidget {
  const _QuestionChoice({
    required this.question,
    required this.locale,
    required this.fallback,
    required this.onTap,
  });
  final PackQuestion question;
  final Locale locale;
  final String fallback;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final full = question.label.resolve(locale, fallbackLocale: fallback);
    final captions = questionCaptions[question.id];
    final label = captions == null
        ? full
        : locale.languageCode == 'fr'
        ? captions.$1
        : captions.$2;
    return Semantics(
      label: full,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Tooltip(
        message: full,
        child: FilledButton(
          key: ValueKey('question-${question.id}'),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xff243247),
            elevation: 2,
            shadowColor: const Color(0xffa4b7ca),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          onPressed: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 62,
                child: Center(child: QuestionPicture(question.id)),
              ),
              const SizedBox(height: 6),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 34),
                child: Center(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
