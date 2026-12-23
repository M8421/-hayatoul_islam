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
          _card('Madd Aarid', 'On allonge de 2, 4 ou 6 temps.', 'Quand on s\'arrête sur un mot avec Madd avant la dernière lettre.'),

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

          _section('7. Makhraj - D\'où sort chaque lettre'),
          _card('La Gorge', '6 lettres : ء هـ ع ح غ خ', 'Profond de la gorge pour ء هـ, milieu pour ع ح, proche de la bouche pour غ خ.'),
          _card('La Langue', '18 lettres sortent de la langue.', 'Exemple : ق sort du fond de la langue, ك un peu devant, ج ش ي du milieu, ل ن ر du bout, ط د ت du bout + dents.'),
          _card('Les Lèvres', '4 lettres : ف ب م و', 'ف : lèvre du bas + dents du haut. ب م و : les deux lèvres.'),
          _card('Le Nez - Ghunna', 'Le son passe par le nez.', 'Pour ن et م avec Shadda, on fait 2 temps de Ghunna.'),

          _section('8. Sifat - Caractère des lettres'),
          _card('Lettres Fortes', 'خص ضغط قظ : خ ص ض غ ط ق ظ', 'On remplit la bouche. Exemple : صَ ≠ سَ'),
          _card('Lettres Douces', 'Les autres lettres.', 'On ne remplit pas la bouche.'),
          _card('Hams - Chuchotées', 'فحثه شخص سكت', 'Il y a de l\'air qui sort. Exemple : س, ش, ت.'),
          _card('Jahr - Voisées', 'Les autres lettres.', 'Pas d\'air, la voix est bloquée. Exemple : ب, ج, د.'),

          _section('9. Règle du Ra ( ر )'),
          _card('Ra Fort', 'On prononce fort.', 'Quand Ra a Fatha ou Damma : رَبّ, رُسُل. Ou quand il a Sukun et avant lui Fatha/Damma.'),
          _card('Ra Léger', 'On prononce léger.', 'Quand Ra a Kasra : رِجَال. Ou quand il a Sukun et avant lui Kasra.'),
          _card('À retenir', 'Regarde la voyelle du Ra et celle d\'avant.', 'C\'est ça qui décide fort ou léger.'),

          _section('10. Règle du Lam de Allah ( الله )'),
          _card('Lam Fort', 'On dit "Allah" fort.', 'Quand avant Allah il y a Fatha ou Damma : قَالَ اللهُ, رَسُولُ اللهِ'),
          _card('Lam Léger', 'On dit "Allah" léger.', 'Quand avant Allah il y a Kasra : بِسْمِ اللهِ'),
          _card('À retenir', 'C\'est la voyelle avant le mot Allah qui décide.', 'Fatha/Damma = fort, Kasra = léger.'),

          _section('11. Hamza et Waqf - Comment s\'arrêter'),
          _card('Hamza', 'ء : coup de gorge.', 'On bloque la voix un instant. Exemple : أَحَد, مُؤْمِن.'),
          _card('Waqf - Arrêt propre', 'Quand tu t\'arrêtes à la fin d\'un verset.', 'La dernière lettre prend Sukun. Exemple : الْعَالَمِينَ devient الْعَالَمِينْ'),
          _card('Ne coupe pas le sens', 'Ne t\'arrête pas au milieu d\'une phrase.', 'Utilise les signes م ج صلى قلى لا pour savoir où t\'arrêter.'),

          _section('12. Pratique - Al-Fatiha verset par verset'),
          _card('Verset 1 : Bismillah', 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', 'Lam de Allah léger car avant il y a Kasra. Ghunna sur مّ. Madd 2 temps sur الرَّحِيمِ si tu t\'arrêtes.'),
          _card('Verset 2 : Alhamdu', 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ', 'Qalqalah sur د de الْحَمْدُ. Ra de رَبِّ fort car Fatha.'),
          _card('Verset 3 : Ar-Rahman', 'الرَّحْمَٰنِ الرَّحِيمِ', 'Shadda sur رّ, on insiste.'),
          _card('Verset 4 : Maliki', 'مَالِكِ يَوْمِ الدِّينِ', 'Madd naturel sur مَا : 2 temps.'),
          _card('Verset 5-7 : Ihdina', 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ', 'ص fort, س léger. Ne confonds pas ص et س.'),
          _card('Conseil', 'Lis lentement, répète 3 fois chaque verset.', 'Écoute un récitateur, puis répète après lui.'),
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
