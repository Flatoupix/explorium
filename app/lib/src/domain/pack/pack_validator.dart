import 'pack_models.dart';

class PackValidationException implements Exception {
  const PackValidationException(this.errors);

  final List<String> errors;

  @override
  String toString() => 'Invalid pack: ${errors.join('; ')}';
}

class PackValidator {
  const PackValidator();

  void validate(PackDefinition pack) {
    final errors = <String>[];

    if (pack.schemaVersion != 1) {
      errors.add('Unsupported schema version ${pack.schemaVersion}');
    }
    if (pack.cards.length < 12) {
      errors.add('A pack must contain at least 12 cards');
    }
    if (pack.boardSize < 12 || pack.boardSize > pack.cards.length) {
      errors.add('boardSize must be between 12 and the card count');
    }
    if (pack.certification.authority.trim().isEmpty ||
        pack.certification.status.trim().isEmpty) {
      errors.add('Certification metadata is required');
    }
    if (!pack.supportedLocales.contains(pack.defaultLocale)) {
      errors.add('The default locale must be supported');
    }

    _checkUnique(pack.cards.map((card) => card.id), 'card', errors);
    _checkUnique(
      pack.questions.map((question) => question.id),
      'question',
      errors,
    );
    _checkUnique(
      pack.questions.map((question) => question.attributeId),
      'question attribute',
      errors,
    );

    for (final locale in pack.supportedLocales) {
      if (!pack.title.values.containsKey(locale)) {
        errors.add('Missing pack title for $locale');
      }
      if (!pack.description.values.containsKey(locale)) {
        errors.add('Missing pack description for $locale');
      }
    }

    for (final question in pack.questions) {
      for (final locale in pack.supportedLocales) {
        if (!question.label.values.containsKey(locale)) {
          errors.add('Question ${question.id} has no $locale label');
        }
      }
    }

    for (final card in pack.cards) {
      for (final locale in pack.supportedLocales) {
        if (!card.name.values.containsKey(locale)) {
          errors.add('Card ${card.id} has no $locale name');
        }
      }
      for (final question in pack.questions) {
        if (!card.attributes.containsKey(question.attributeId)) {
          errors.add('Card ${card.id} is missing ${question.attributeId}');
        }
      }
    }

    final signatures = <String, String>{};
    for (final card in pack.cards) {
      final signature = pack.questions
          .map((question) => card.attributes[question.attributeId])
          .join('|');
      final matchingCard = signatures[signature];
      if (matchingCard != null) {
        errors.add(
          'Cards $matchingCard and ${card.id} cannot be distinguished by questions',
        );
      } else {
        signatures[signature] = card.id;
      }
    }

    if (errors.isNotEmpty) {
      throw PackValidationException(errors);
    }
  }

  void _checkUnique(
    Iterable<String> values,
    String label,
    List<String> errors,
  ) {
    final seen = <String>{};
    for (final value in values) {
      if (!seen.add(value)) {
        errors.add('Duplicate $label id: $value');
      }
    }
  }
}
