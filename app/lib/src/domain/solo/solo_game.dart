enum SoloGameStatus { playing, won, lost }

class SoloGameState {
  const SoloGameState({
    required this.id,
    required this.packId,
    required this.packVersion,
    required this.boardCardIds,
    required this.secretCardId,
    required this.eliminatedCardIds,
    required this.askedQuestionIds,
    required this.attemptsRemaining,
    required this.status,
    required this.updatedAt,
  });

  factory SoloGameState.fromJson(Map<String, dynamic> json) {
    return SoloGameState(
      id: json['id']! as String,
      packId: json['packId']! as String,
      packVersion: json['packVersion']! as String,
      boardCardIds: (json['boardCardIds']! as List<dynamic>).cast<String>(),
      secretCardId: json['secretCardId']! as String,
      eliminatedCardIds: (json['eliminatedCardIds']! as List<dynamic>)
          .cast<String>()
          .toSet(),
      askedQuestionIds: (json['askedQuestionIds']! as List<dynamic>)
          .cast<String>()
          .toSet(),
      attemptsRemaining: json['attemptsRemaining']! as int,
      status: SoloGameStatus.values.byName(json['status']! as String),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(json['updatedAt']! as int),
    );
  }

  final String id;
  final String packId;
  final String packVersion;
  final List<String> boardCardIds;
  final String secretCardId;
  final Set<String> eliminatedCardIds;
  final Set<String> askedQuestionIds;
  final int attemptsRemaining;
  final SoloGameStatus status;
  final DateTime updatedAt;

  Iterable<String> get activeCardIds =>
      boardCardIds.where((cardId) => !eliminatedCardIds.contains(cardId));

  SoloGameState copyWith({
    Set<String>? eliminatedCardIds,
    Set<String>? askedQuestionIds,
    int? attemptsRemaining,
    SoloGameStatus? status,
    DateTime? updatedAt,
  }) {
    return SoloGameState(
      id: id,
      packId: packId,
      packVersion: packVersion,
      boardCardIds: boardCardIds,
      secretCardId: secretCardId,
      eliminatedCardIds: eliminatedCardIds ?? this.eliminatedCardIds,
      askedQuestionIds: askedQuestionIds ?? this.askedQuestionIds,
      attemptsRemaining: attemptsRemaining ?? this.attemptsRemaining,
      status: status ?? this.status,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'packId': packId,
    'packVersion': packVersion,
    'boardCardIds': boardCardIds,
    'secretCardId': secretCardId,
    'eliminatedCardIds': eliminatedCardIds.toList(growable: false),
    'askedQuestionIds': askedQuestionIds.toList(growable: false),
    'attemptsRemaining': attemptsRemaining,
    'status': status.name,
    'updatedAt': updatedAt.millisecondsSinceEpoch,
  };
}
