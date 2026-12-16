class Hadith {
  final String titre;
  final String texte;
  final String source;
  final String categorie;
  Hadith({required this.titre, required this.texte, required this.source, required this.categorie});
}

final List<Hadith> hadiths = [
  // JOUR 1 - 5 hadiths
  Hadith(titre: 'L\'intention', texte: 'Les actes ne valent que par leurs intentions.', source: 'Bukhari & Muslim', categorie: 'Foi'),
  Hadith(titre: 'La prière pilier', texte: 'La prière est le pilier de la religion.', source: 'Bukhari', categorie: 'Prière'),
  Hadith(titre: 'Le mensonge', texte: 'Le mensonge conduit à la perversion, et la perversion conduit à l\'Enfer.', source: 'Bukhari & Muslim', categorie: 'Bon Comportement'),
  Hadith(titre: 'La colère', texte: 'Le fort n\'est pas celui qui terrasse les gens, mais celui qui se maîtrise dans la colère.', source: 'Bukhari', categorie: 'Bon Comportement'),
  Hadith(titre: 'La propreté', texte: 'La propreté est la moitié de la foi.', source: 'Muslim', categorie: 'Propreté'),
  // JOUR 2
  Hadith(titre: 'La patience', texte: 'La patience est une lumière.', source: 'Muslim', categorie: 'Foi'),
  Hadith(titre: 'La prière en groupe', texte: 'La prière en groupe vaut 27 fois plus que la prière seul.', source: 'Bukhari', categorie: 'Prière'),
  Hadith(titre: 'Le voisin', texte: 'Celui qui croit en Allah et au Jour Dernier, qu\'il honore son voisin.', source: 'Bukhari & Muslim', categorie: 'Bon Comportement'),
  Hadith(titre: 'La douceur', texte: 'Allah est Doux et Il aime la douceur en toute chose.', source: 'Bukhari & Muslim', categorie: 'Bon Comportement'),
  Hadith(titre: 'Le dhikr', texte: 'Les meilleurs d\'entre vous sont ceux qui apprennent le Coran et l\'enseignent.', source: 'Bukhari', categorie: 'Coran'),
  // JOUR 3
  Hadith(titre: 'La sincérité', texte: 'Sois sincère, la sincérité mène au Paradis.', source: 'Bukhari', categorie: 'Foi'),
  Hadith(titre: 'Fajr', texte: 'Celui qui prie Fajr en groupe est sous la protection d\'Allah.', source: 'Muslim', categorie: 'Prière'),
  Hadith(titre: 'Les parents', texte: 'Le Paradis se trouve sous les pieds des mères.', source: 'Nasaï', categorie: 'Famille'),
  Hadith(titre: 'L\'entraide', texte: 'Allah aide Son serviteur tant que celui-ci aide son frère.', source: 'Muslim', categorie: 'Bon Comportement'),
  Hadith(titre: 'Le pardon', texte: 'Pardonne, et Allah te pardonnera.', source: 'Tirmidhi', categorie: 'Foi'),
  // JOUR 4
  Hadith(titre: 'La confiance', texte: 'Si vous placiez votre confiance en Allah comme il se doit, Il vous nourrirait comme Il nourrit l\'oiseau.', source: 'Tirmidhi', categorie: 'Foi'),
  Hadith(titre: 'La prière à l\'heure', texte: 'La meilleure œuvre est la prière accomplie à son heure.', source: 'Bukhari', categorie: 'Prière'),
  Hadith(titre: 'La famille', texte: 'Le meilleur d\'entre vous est le meilleur envers sa famille.', source: 'Tirmidhi', categorie: 'Famille'),
  Hadith(titre: 'La parole bonne', texte: 'Une bonne parole est une aumône.', source: 'Bukhari & Muslim', categorie: 'Bon Comportement'),
  Hadith(titre: 'La modestie', texte: 'La pudeur ne produit que du bien.', source: 'Bukhari & Muslim', categorie: 'Propreté'),
  // JOUR 5
  Hadith(titre: 'Le repentir', texte: 'Celui qui se repent d\'un péché est comme celui qui n\'a pas péché.', source: 'Ibn Majah', categorie: 'Foi'),
  Hadith(titre: 'Le Ramadan', texte: 'Celui qui jeûne Ramadan avec foi et en espérant la récompense, ses péchés passés lui seront pardonnés.', source: 'Bukhari', categorie: 'Jeûne'),
  Hadith(titre: 'Le respect', texte: 'N\'est pas des nôtres celui qui ne respecte pas nos aînés.', source: 'Tirmidhi', categorie: 'Bon Comportement'),
  Hadith(titre: 'Le travail', texte: 'Nul n\'a mangé une nourriture meilleure que celle gagnée par le travail de ses mains.', source: 'Bukhari', categorie: 'Bon Comportement'),
  Hadith(titre: 'La fraternité', texte: 'Le croyant est pour le croyant comme une construction, ils se soutiennent les uns les autres.', source: 'Bukhari', categorie: 'Foi'),
  // JOUR 6
  Hadith(titre: 'La gratitude', texte: 'Celui qui ne remercie pas les gens ne remercie pas Allah.', source: 'Tirmidhi', categorie: 'Foi'),
  Hadith(titre: 'La nuit', texte: 'La meilleure prière après l\'obligatoire est la prière de la nuit.', source: 'Muslim', categorie: 'Prière'),
  Hadith(titre: 'L\'honnêteté', texte: 'Le commerçant honnête sera avec les prophètes et les martyrs.', source: 'Tirmidhi', categorie: 'Bon Comportement'),
  Hadith(titre: 'L\'amour d\'Allah', texte: 'Dis : Si vous aimez Allah, suivez-moi, Allah vous aimera.', source: 'Coran 3:31', categorie: 'Foi'),
  Hadith(titre: 'La science', texte: 'La recherche de la science est une obligation pour tout musulman.', source: 'Ibn Majah', categorie: 'Coran'),
  // JOUR 7
  Hadith(titre: 'La miséricorde', texte: 'Ceux qui font miséricorde, le Tout Miséricordieux leur fera miséricorde.', source: 'Tirmidhi', categorie: 'Foi'),
  Hadith(titre: 'La prière du vendredi', texte: 'Le meilleur jour sur lequel le soleil s\'est levé est le vendredi.', source: 'Muslim', categorie: 'Prière'),
  Hadith(titre: 'Le bon cœur', texte: 'Dans le corps il y a un morceau de chair, s\'il est sain tout le corps est sain : c\'est le cœur.', source: 'Bukhari', categorie: 'Foi'),
  Hadith(titre: 'La solidarité', texte: 'Aucun de vous ne croit vraiment tant qu\'il n\'aime pas pour son frère ce qu\'il aime pour lui-même.', source: 'Bukhari', categorie: 'Bon Comportement'),
  Hadith(titre: 'La fin', texte: 'Que celui qui croit en Allah et au Jour Dernier dise du bien ou qu\'il se taise.', source: 'Bukhari & Muslim', categorie: 'Bon Comportement'),
];
