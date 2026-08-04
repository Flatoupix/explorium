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

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              pack.title.resolve(locale, fallbackLocale: pack.defaultLocale),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              strings.soloExpedition,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: _GameStatus(
                remainingLabel: strings.remaining(activeCount),
                attemptsLabel: strings.attempts(state.attemptsRemaining),
                attempts: state.attemptsRemaining,
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final columns = switch (constraints.maxWidth) {
                    < 380 => 2,
                    < 560 => 3,
                    < 840 => 4,
                    _ => 6,
                  };
                  return GridView.builder(
                    key: const PageStorageKey('solo-board'),
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: state.boardCardIds.length,
                    itemBuilder: (context, index) {
                      final card = cardsById[state.boardCardIds[index]]!;
                      return _DinosaurCard(
                        card: card,
                        displayName: card.name.resolve(
                          locale,
                          fallbackLocale: pack.defaultLocale,
                        ),
                        isEliminated: state.eliminatedCardIds.contains(card.id),
                        isSelected: controller.selectedCardId == card.id,
                        onTap: () => controller.selectCard(card.id),
                      );
                    },
                  );
                },
              ),
            ),
            _GameActions(
              canPropose:
                  controller.selectedCardId != null && !controller.isBusy,
              canAsk:
                  controller.usefulQuestions.isNotEmpty && !controller.isBusy,
              askLabel: strings.askQuestion,
              proposeLabel: strings.propose,
              onAsk: () => _askQuestion(context),
              onPropose: () => _propose(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _askQuestion(BuildContext context) async {
    final strings = AppStrings.of(context);
    final locale = Localizations.localeOf(context);
    final questions = controller.usefulQuestions;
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
        title: Text(strings.confirmProposal),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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

class _GameStatus extends StatelessWidget {
  const _GameStatus({
    required this.remainingLabel,
    required this.attemptsLabel,
    required this.attempts,
  });

  final String remainingLabel;
  final String attemptsLabel;
  final int attempts;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.filter_alt_outlined, size: 19),
          const SizedBox(width: 7),
          Text(remainingLabel, style: Theme.of(context).textTheme.labelLarge),
          const Spacer(),
          Semantics(
            label: attemptsLabel,
            child: Row(
              children: List.generate(
                3,
                (index) => Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Icon(
                    index < attempts
                        ? Icons.explore_rounded
                        : Icons.explore_outlined,
                    size: 19,
                    color: index < attempts
                        ? ExploriumTheme.coral
                        : Theme.of(context).colorScheme.outline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DinosaurCard extends StatelessWidget {
  const _DinosaurCard({
    required this.card,
    required this.displayName,
    required this.isEliminated,
    required this.isSelected,
    required this.onTap,
  });

  final PackCard card;
  final String displayName;
  final bool isEliminated;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final semanticsSuffix = isEliminated
        ? strings.eliminatedLabel
        : isSelected
        ? strings.selected
        : '';
    return Semantics(
      button: !isEliminated,
      selected: isSelected,
      label: '$displayName $semanticsSuffix',
      child: AnimatedOpacity(
        opacity: isEliminated ? 0.30 : 1,
        duration: const Duration(milliseconds: 260),
        child: Material(
          color: Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isEliminated ? null : onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  width: isSelected ? 3 : 1,
                  color: isSelected
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(card.imageAsset, fit: BoxFit.cover),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                ExploriumTheme.midnight.withValues(alpha: 0.72),
                              ],
                            ),
                          ),
                        ),
                        if (isEliminated)
                          const Center(
                            child: Icon(
                              Icons.close_rounded,
                              color: ExploriumTheme.ivory,
                              size: 42,
                            ),
                          )
                        else
                          Center(
                            child: Text(
                              displayName.characters.first.toUpperCase(),
                              style: const TextStyle(
                                color: ExploriumTheme.ivory,
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 8,
                    ),
                    child: Text(
                      displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.05,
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

class _GameActions extends StatelessWidget {
  const _GameActions({
    required this.canPropose,
    required this.canAsk,
    required this.askLabel,
    required this.proposeLabel,
    required this.onAsk,
    required this.onPropose,
  });

  final bool canPropose;
  final bool canAsk;
  final String askLabel;
  final String proposeLabel;
  final VoidCallback onAsk;
  final VoidCallback onPropose;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: OutlinedButton.icon(
                  onPressed: canAsk ? onAsk : null,
                  icon: const Icon(Icons.help_outline_rounded),
                  label: Text(askLabel, maxLines: 1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: canPropose ? onPropose : null,
                  icon: const Icon(Icons.flag_outlined),
                  label: Text(proposeLabel, maxLines: 1),
                ),
              ),
            ],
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
                    aspectRatio: 1.15,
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
                          Center(
                            child: Icon(
                              won
                                  ? Icons.emoji_events_outlined
                                  : Icons.help_outline,
                              size: 78,
                              color: ExploriumTheme.ivory,
                            ),
                          ),
                        ],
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
