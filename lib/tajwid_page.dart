import 'package:flutter/material.dart';

class TajwidPage extends StatelessWidget {
  const TajwidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cours Complet de Tajwid')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section('1. Les Voyelles'),
          _card('Fatha ( َ )', 'Son "a". Exemple : بَ', 'On ouvre la bouche.'),
          _card('Damma ( ُ )', 'Son "ou". Exemple : بُ', 'On arrondit les lèvres.'),
          _card('Kasra ( ِ )', 'Son "i". Exemple : بِ', 'On baisse la mâchoire.'),

          _section('2. Sukun, Shadda, Tanwin'),
          _card('Sukun ( ْ )', 'La lettre n\'a pas de voyelle. Exemple : بْ', 'On s\'arrête dessus.'),
          _card('Shadda ( ّ )', 'La lettre est doublée. Exemple : بّ', 'On insiste, comme 2 fois.'),
          _card('Tanwin ( ً ٌ ٍ )', 'Un "n" à la fin. Exemple : بً', 'On prononce "ban, boun, bin".'),

          _section('3. Les Madd - Allongements'),
          _card('Madd Naturel', 'On allonge de 2 temps.', 'Exemple : قَالَ'),
          _card('Madd Muttasil', 'On allonge de 4 à 5 temps.', 'Quand le Madd et la Hamza sont dans le même mot.'),
          _card('Madd Munfasil', 'On allonge de 2 à 5 temps.', 'Quand le Madd est à la fin d\'un mot et la Hamza au début du suivant.'),
          _card('Madd Lazim', 'On allonge de 6 temps.', 'Le plus long, obligatoire.'),

          _section('4. Les Règles du Noun Sakinah'),
          _card('Ikhfa', 'On cache le "n".', 'Exemple : مِنْ قَبْلِ'),
          _card('Idgham', 'On fusionne le "n" dans la lettre suivante.', 'Exemple : مِنْ رَبِّهِمْ'),
          _card('Iqlab', 'Le "n" devient "m".', 'Exemple : مِنْ بَعْدِ'),
          _card('Izhar', 'On prononce le "n" clairement.', 'Exemple : مِنْ أَهْلِ'),

          _section('5. Autres Règles'),
          _card('Qalqalah', 'Petit rebond de la lettre.', 'Lettres : ق ط ب ج د. Exemple : الْحَقُّ'),
          _card('Mim Sakinah', 'Même règles que le Noun, mais avec Mim.', 'Ikhfa, Idgham, Izhar.'),

          _section('6. Les Signes d\'Arrêt - Visibles en lisant le Coran'),
          _card('م - Waqf Lazim', 'ARRÊT OBLIGATOIRE.', 'Tu dois t\'arrêter ici.'),
          _card('ج - Waqf Jaiz', 'Tu peux t\'arrêter ou continuer.', 'Les deux sont permis.'),
          _card('صلى - Al Wasl Awla', 'Mieux de CONTINUER.', 'Ne t\'arrête pas, c\'est mieux de continuer.'),
          _card('قلى - Al Waqf Awla', 'Mieux de S\'ARRÊTER.', 'C\'est mieux de t\'arrêter ici.'),
          _card('لا - La', 'NE T\'ARRÊTE PAS.', 'Interdit de s\'arrêter ici, continue.'),
          _card('∴ - Sajda', 'Prosternation de lecture.', 'Quand tu vois ce signe, tu fais une Sajda.'),
          _card('۞ - Fin de Juz', 'Fin d\'une partie du Coran.', 'Repère pour la lecture.'),
        ],
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
    );
  }

  Widget _card(String title, String subtitle, String desc) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$subtitle\n$desc'),
        isThreeLine: true,
      ),
    );
  }
}
