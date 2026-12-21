import 'dart:ui';

typedef PackAttributes = Map<String, bool>;

class LocalizedText {
  LocalizedText(this.values);

  factory LocalizedText.fromJson(Object? json) {
    final map = json! as Map<String, dynamic>;
    return LocalizedText(
      map.map((key, value) => MapEntry(key, value! as String)),
    );
  }

  final Map<String, String> values;

  String resolve(Locale locale, {required String fallbackLocale}) {
    return values[locale.languageCode] ??
        values[fallbackLocale] ??
        values.values.first;
  }
}

class PackCertification {
  const PackCertification({required this.authority, required this.status});

  factory PackCertification.fromJson(Object? json) {
    final map = json! as Map<String, dynamic>;
    return PackCertification(
      authority: map['authority']! as String,
      status: map['status']! as String,
    );
  }

  final String authority;
  final String status;
}

class PackTheme {
  const PackTheme({required this.accent, required this.darkAccent});

  factory PackTheme.fromJson(Object? json) {
    final map = json! as Map<String, dynamic>;
    return PackTheme(
      accent: map['accent']! as String,
      darkAccent: map['darkAccent']! as String,
    );
  }

  final String accent;
  final String darkAccent;
}

class PackQuestion {
  const PackQuestion({
    required this.id,
    required this.attributeId,
    this.topic,
    required this.label,
  });

  factory PackQuestion.fromJson(Object? json) {
    final map = json! as Map<String, dynamic>;
    return PackQuestion(
      id: map['id']! as String,
      topic: map['topic'] as String?,
      attributeId: map['attributeId']! as String,
      label: LocalizedText.fromJson(map['label']),
    );
  }

  final String id;
  final String attributeId;
  final String? topic;
  final LocalizedText label;
}

class PackCard {
  const PackCard({
    required this.id,
    required this.name,
    required this.imageAsset,
    this.fact,
    required this.attributes,
  });

  factory PackCard.fromJson(Object? json) {
    final map = json! as Map<String, dynamic>;
    final rawAttributes = map['attributes']! as Map<String, dynamic>;
    return PackCard(
      id: map['id']! as String,
      name: LocalizedText.fromJson(map['name']),
      fact: map['fact'] == null ? null : LocalizedText.fromJson(map['fact']),
      imageAsset: map['image']! as String,
      attributes: rawAttributes.map(
        (key, value) => MapEntry(key, value! as bool),
      ),
    );
  }

  final String id;
  final LocalizedText name;
  final String imageAsset;
  final LocalizedText? fact;
  final PackAttributes attributes;
}

class PackDefinition {
  const PackDefinition({
    required this.schemaVersion,
    required this.id,
    required this.version,
    required this.certification,
    required this.defaultLocale,
    required this.supportedLocales,
    required this.title,
    required this.description,
    required this.coverImage,
    required this.boardSize,
    required this.theme,
    required this.questions,
    required this.cards,
  });

  factory PackDefinition.fromJson(Map<String, dynamic> json) {
    return PackDefinition(
      schemaVersion: json['schemaVersion']! as int,
      id: json['id']! as String,
      version: json['version']! as String,
      certification: PackCertification.fromJson(json['certification']),
      defaultLocale: json['defaultLocale']! as String,
      supportedLocales: (json['supportedLocales']! as List<dynamic>)
          .cast<String>(),
      title: LocalizedText.fromJson(json['title']),
      description: LocalizedText.fromJson(json['description']),
      coverImage: json['coverImage']! as String,
      boardSize: json['boardSize']! as int,
      theme: PackTheme.fromJson(json['theme']),
      questions: (json['questions']! as List<dynamic>)
          .map(PackQuestion.fromJson)
          .toList(growable: false),
      cards: (json['cards']! as List<dynamic>)
          .map(PackCard.fromJson)
          .toList(growable: false),
    );
  }

  final int schemaVersion;
  final String id;
  final String version;
  final PackCertification certification;
  final String defaultLocale;
  final List<String> supportedLocales;
  final LocalizedText title;
  final LocalizedText description;
  final String coverImage;
  final int boardSize;
  final PackTheme theme;
  final List<PackQuestion> questions;
  final List<PackCard> cards;

  Map<String, PackCard> get cardsById => {
    for (final card in cards) card.id: card,
  };
  Map<String, PackQuestion> get questionsById => {
    for (final question in questions) question.id: question,
  };
}
