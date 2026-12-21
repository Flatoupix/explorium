import 'package:flutter/material.dart';

// Short captions belong to the choice grid. Keep the pack's full question
// for the spoken label, the answer and the history.
const questionCaptions = <String, (String, String)>{
  'sea': ('Mer', 'Sea'),
  'wet': ('Mares et marais', 'Ponds and marshes'),
  'cold': ('Neige et glace', 'Snow and ice'),
  'mammal': ('Mammifère', 'Mammal'),
  'bird': ('Oiseau', 'Bird'),
  'insect': ('Insecte', 'Insect'),
  'fish': ('Poisson', 'Fish'),
  'reptile': ('Reptile', 'Reptile'),
  'four': ('Quatre pattes', 'Four legs'),
  'flight': ('Vol', 'Flight'),
  'jump': ('Grands bonds', 'Leaping'),
  'stripes': ('Rayures', 'Stripes'),
  'dots': ('Points noirs', 'Black dots'),
  'spots': ('Taches', 'Spots'),
  'bw': ('Noir et blanc', 'Black and white'),
  'orange': ('Orange', 'Orange'),
  'blue': ('Bleu', 'Blue'),
  'red': ('Rouge', 'Red'),
  'green': ('Vert', 'Green'),
  'yellow': ('Jaune ou doré', 'Yellow or gold'),
  'purple': ('Violet', 'Purple'),
  'shell': ('Coquille ou carapace', 'Shell'),
  'neck': ('Très long cou', 'Very long neck'),
  'fin': ('Aileron dorsal', 'Dorsal fin'),
  'trunk': ('Trompe', 'Trunk'),
  'beak': ('Bec crochu', 'Hooked beak'),
  'arms': ('Bras ou tentacules', 'Arms or tentacles'),
  'carnivore': ('Carnivore', 'Carnivore'),
  'herbivore': ('Herbivore', 'Herbivore'),
  'bipedal': ('Deux pattes', 'Two legs'),
  'quadrupedal': ('Quatre pattes', 'Four legs'),
  'long-neck': ('Très long cou', 'Very long neck'),
  'horns': ('Cornes', 'Horns'),
  'armor': ('Armure', 'Armour'),
  'crest': ('Crête', 'Crest'),
  'feathers': ('Plumes', 'Feathers'),
  'very-large': ('Plus de 10 m', 'Over 10 m'),
  'small': ('Moins de 3 m', 'Under 3 m'),
  'cretaceous': ('Crétacé', 'Cretaceous'),
  'jurassic': ('Jurassique', 'Jurassic'),
  'triassic': ('Trias', 'Triassic'),
  'sail': ('Voile dorsale', 'Back sail'),
  'duck-bill': ('Bec de canard', 'Duck bill'),
  'tail-weapon': ('Queue armée', 'Tail weapon'),
  'long-snout': ('Long museau', 'Long snout'),
  'vehicle': ('Transport', 'Transport'),
  'kitchen': ('Cuisine', 'Kitchen'),
  'music': ('Musique', 'Music'),
  'school': ('École', 'School'),
  'space': ('Voyager dans l’espace', 'Space travel'),
  'fly': ('Voler', 'Fly'),
  'heat': ('Aller sur le feu', 'Stovetop'),
  'draw': ('Dessiner ou peindre', 'Draw or paint'),
  'open': ('Ouvrir ou déplier', 'Open or unfold'),
  'wheels': ('Roues', 'Wheels'),
  'lid': ('Couvercle', 'Lid'),
  'strings': ('Cordes musicales', 'Musical strings'),
  'handle': ('Anse ou manche', 'Handle'),
  'lens': ('Grossir ou éclairer', 'Magnify or light'),
  'teeth': ('Dents', 'Teeth'),
  'round': ('Récipient rond', 'Round container'),
  'flat': ('Rectangle plat', 'Flat rectangle'),
  'wire': ('Boucles de fil', 'Wire loops'),
  'wood': ('Bois', 'Wood'),
  'steel': ('Métal gris', 'Grey metal'),
  'fabric': ('Voile ou toile', 'Sail or fabric'),
};

class QuestionPicture extends StatelessWidget {
  const QuestionPicture(this.id, {super.key, this.size = 62});
  final String id;
  final double size;

  static const _examples = {
    'mammal': 'animals/fox',
    'bird': 'animals/macaw',
    'insect': 'animals/bee',
    'fish': 'animals/clownfish',
    'reptile': 'animals/crocodile',
    'four': 'animals/zebra',
    'flight': 'animals/hummingbird',
    'neck': 'animals/giraffe',
    'bipedal': 'dinosaurs/tyrannosaurus',
    'quadrupedal': 'dinosaurs/triceratops',
    'very-large': 'dinosaurs/brachiosaurus',
    'small': 'dinosaurs/compsognathus',
    'cretaceous': 'dinosaurs/ankylosaurus',
    'jurassic': 'dinosaurs/stegosaurus',
    'triassic': 'dinosaurs/plateosaurus',
    'vehicle': 'objects/car',
    'kitchen': 'objects/frying-pan',
    'music': 'objects/trumpet',
    'school': 'objects/backpack',
    'space': 'objects/rocket',
    'fly': 'objects/plane',
    'draw': 'objects/paintbrush',
    'open': 'objects/book',
    'teeth': 'objects/fork',
    'round': 'objects/teapot',
    'flat': 'objects/eraser',
    'wire': 'objects/whisk',
  };
  static const _colors = {
    'red': Color(0xfff44343),
    'green': Color(0xff38b953),
    'blue': Color(0xff148cfa),
    'yellow': Color(0xffffcc22),
    'purple': Color(0xff9947de),
    'orange': Color(0xffff871c),
  };
  static String? asset(String id) {
    if (_colors.containsKey(id) ||
        id == 'bw' ||
        !questionCaptions.containsKey(id)) {
      return null;
    }
    final example = _examples[id];
    if (example == null) return 'assets/pictograms/$id.webp';
    final parts = example.split('/');
    return 'assets/packs/${parts.first}/images/${parts.last}.webp';
  }

  @override
  Widget build(BuildContext context) {
    final path = asset(id);
    if (path != null) {
      final image = Image.asset(
        path,
        width: size,
        height: size,
        excludeFromSemantics: true,
      );
      return _examples.containsKey(id)
          ? ClipRRect(
              borderRadius: BorderRadius.circular(size * .28),
              child: image,
            )
          : image;
    }
    if (id != 'bw' && !_colors.containsKey(id)) {
      return Icon(Icons.help_outline, size: size);
    }
    return Container(
      width: size * .82,
      height: size * .82,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _colors[id],
        border: Border.all(color: Colors.black12),
        gradient: id == 'bw'
            ? const LinearGradient(
                colors: [Colors.black, Colors.white],
                stops: [.5, .5],
              )
            : null,
        boxShadow: const [
          BoxShadow(color: Colors.black12, offset: Offset(0, 3)),
        ],
      ),
    );
  }
}
