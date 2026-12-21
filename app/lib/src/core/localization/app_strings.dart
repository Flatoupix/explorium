import 'package:flutter/widgets.dart';

class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;

  bool get _fr => locale.languageCode == 'fr';

  static AppStrings of(BuildContext context) =>
      AppStrings(Localizations.localeOf(context));

  String get appName => 'Explorium';
  String get tagline => _fr
      ? 'Chaque collection devient un terrain de déduction.'
      : 'Every collection becomes a field of deduction.';
  String get soloExpedition => _fr ? 'Expédition solo' : 'Solo expedition';
  String get newGame => _fr ? 'Nouvelle partie' : 'New game';
  String get resumeGame => _fr ? 'Reprendre la partie' : 'Resume game';
  String get developmentPack =>
      _fr ? 'Pack de développement' : 'Development pack';
  String get cardsOnBoard =>
      _fr ? '24 spécimens sur le terrain' : '24 specimens in the field';
  String get howToPlay => _fr
      ? 'Pose des questions, élimine les pistes et identifie le spécimen mystère en trois propositions maximum.'
      : 'Ask questions, eliminate leads, and identify the mystery specimen in no more than three guesses.';
  String trait(String id, String fallback) => switch (id) {
    'carnivore' => 'Carnivore',
    'herbivore' => 'Herbivore',
    'bipedal' => _fr ? 'Bipède' : 'Biped',
    'quadrupedal' => _fr ? 'Quadrupède' : 'Quadruped',
    'long-neck' => _fr ? 'Long cou' : 'Long neck',
    'horns' => _fr ? 'Cornes' : 'Horns',
    'armor' => _fr ? 'Armure' : 'Armor',
    'crest' => _fr ? 'Crête' : 'Crest',
    'feathers' => _fr ? 'Plumes' : 'Feathers',
    'very-large' => _fr ? 'Très grand' : 'Very large',
    'cretaceous' => _fr ? 'Crétacé' : 'Cretaceous',
    'jurassic' => _fr ? 'Jurassique' : 'Jurassic',
    'triassic' => _fr ? 'Trias' : 'Triassic',
    'sail' => _fr ? 'Voile dorsale' : 'Back sail',
    'duck-bill' => _fr ? 'Bec de canard' : 'Duck bill',
    'tail-weapon' => _fr ? 'Queue armée' : 'Tail weapon',
    'small' => _fr ? 'Petite taille' : 'Small',
    'long-snout' => _fr ? 'Long museau' : 'Long snout',
    _ => '$fallback ${answer(true)}',
  };
  String get history => _fr ? 'Historique' : 'History';
  String get emptyHistory =>
      _fr ? 'Aucune question posée.' : 'No questions yet.';
  String get chooseCard => _fr ? 'Choisis une carte' : 'Choose a card';
  String topic(String id) => switch (id) {
    'habitat' => 'Habitat',
    'family' => _fr ? 'Famille' : 'Family',
    'pattern' => _fr ? 'Motif' : 'Pattern',
    'color' => _fr ? 'Couleur' : 'Colour',
    'use' => _fr ? 'Usage' : 'Use',
    'action' => 'Action',
    'parts' => _fr ? 'Pièces' : 'Parts',
    'shape' => _fr ? 'Forme' : 'Shape',
    'material' => _fr ? 'Matière' : 'Material',
    'diet' => _fr ? 'Régime' : 'Diet',
    'size' => _fr ? 'Taille' : 'Size',
    'legs' => _fr ? 'Pattes' : 'Legs',
    'head' => _fr ? 'Tête' : 'Head',
    'body' => _fr ? 'Corps' : 'Body',
    'period' => _fr ? 'Période' : 'Period',
    _ => 'Questions',
  };
  String get askQuestion => _fr ? 'Poser une question' : 'Ask a question';
  String get propose => _fr ? 'Proposer' : 'Guess';
  String get chooseQuestion =>
      _fr ? 'Choisis une question' : 'Choose a question';
  String get noUsefulQuestion => _fr
      ? 'Plus aucune question utile. Il est temps de proposer.'
      : 'No useful question remains. Time to make a guess.';
  String get selectCardFirst => _fr
      ? 'Sélectionne d’abord une carte encore active.'
      : 'Select an active card first.';
  String get confirmProposal =>
      _fr ? 'Confirmer la proposition ?' : 'Confirm your guess?';
  String proposalWarning(int attempts) => _fr
      ? 'Une erreur éliminera cette carte. Il te reste $attempts proposition${attempts > 1 ? 's' : ''}.'
      : 'A wrong guess eliminates this card. You have $attempts guess${attempts > 1 ? 'es' : ''} left.';
  String get cancel => _fr ? 'Annuler' : 'Cancel';
  String get confirm => _fr ? 'Confirmer' : 'Confirm';
  String answer(bool value) =>
      value ? (_fr ? 'Oui' : 'Yes') : (_fr ? 'Non' : 'No');
  String eliminated(int count) => _fr
      ? '$count carte${count > 1 ? 's' : ''} éliminée${count > 1 ? 's' : ''}'
      : '$count card${count == 1 ? '' : 's'} eliminated';
  String remaining(int count) => _fr ? '$count en lice' : '$count remaining';
  String attempts(int count) => _fr
      ? '$count essai${count > 1 ? 's' : ''}'
      : '$count guess${count == 1 ? '' : 'es'}';
  String get wrongProposal =>
      _fr ? 'Essaie une autre carte.' : 'That is not the right specimen.';
  String get victory => _fr ? 'Carte trouvée !' : 'Specimen identified!';
  String get victoryBody => _fr
      ? 'Belle déduction. Tu as complété cette expédition.'
      : 'Great deduction. You completed this expedition.';
  String get defeat => _fr ? 'Le mystère demeure…' : 'The mystery remains…';
  String get defeatBody => _fr
      ? 'Tes trois propositions sont épuisées. La carte reste secrète pour ta prochaine expédition.'
      : 'You used all three guesses. The specimen stays secret for your next expedition.';
  String get playAgain => _fr ? 'Rejouer' : 'Play again';
  String get backToCamp => _fr ? 'Retour au camp' : 'Back to camp';
  String get loading =>
      _fr ? 'Préparation de l’expédition…' : 'Preparing the expedition…';
  String get initializationError => _fr
      ? 'Impossible de préparer Explorium.'
      : 'Explorium could not be prepared.';
  String get selected => _fr ? 'sélectionné' : 'selected';
  String get eliminatedLabel => _fr ? 'éliminé' : 'eliminated';
}
