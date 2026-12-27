import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as Math;
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:quran/quran.dart' as quran;
import 'package:adhan/adhan.dart' as adhan;
import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.asset('assets/logo_hayatoul.webp', height: 52, width: 52, fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(height: 52, width: 52, color: AppTheme.green, child: const Icon(Icons.mosque, color: Colors.white))),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('HAYATOUL', style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.bold, fontSize: 22, letterSpacing: 1)),
                        Text('ISLAM', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 6)),
                        Text('Votre compagnon au quotidien', style: TextStyle(color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: AppTheme.green)),
                  IconButton(onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())); }, icon: const Icon(Icons.settings, color: AppTheme.green)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Assalamu Alaikum,', style: TextStyle(color: Colors.grey, fontSize: 13)),
                        Text('Bonjour', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on, color: AppTheme.gold, size: 18),
                        SizedBox(width: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Niamey', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text('Niger', style: TextStyle(color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                        Icon(Icons.keyboard_arrow_down, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: AppTheme.green, borderRadius: BorderRadius.circular(22)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Vendredi 20 Juin 2026\n27 Dhul-Hijjah 1447H', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Prochaine prière', style: TextStyle(color: Colors.white70, fontSize: 13)),
                              Text('Maghrib', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('dans', style: TextStyle(color: Colors.white70, fontSize: 11)),
                            Text('02:14:36', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                            Text('Il reste', style: TextStyle(color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
                            const SizedBox(height: 18),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Horaires de prière', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Aujourd'hui  >", style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _prayerBig('Fajr', '05:30', '05:00', false),
                    _prayerBig('Dhuhr', '13:20', '04:12', false),
                    _prayerBig('Asr', '16:07', '04:12', false),
                    _prayerBig('Maghrib', '19:00', 'En cours', true),
                    _prayerBig('Isha', '20:05', '05:00', false),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text('Accès rapide', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _menuCard(context, Icons.book, 'Coran', 'Lire & écouter', QuranPage()),
                  _menuCard(context, Icons.menu_book, 'Hadith', 'Paroles du Prophète', HadithPage()),
                  _menuCard(context, Icons.explore, 'Qibla', 'Direction Kaaba', QiblaPage()),
                  _menuCard(context, Icons.favorite, 'Invocations', 'Duas & Adhkar', InvocationsPage()),
                  _menuCard(context, Icons.calendar_month, 'Calendrier', 'Dates & fêtes', CalendarPage()),
                  _menuCard(context, Icons.balance, 'Fiqh', 'Règles & avis', FiqhPage()),
                  _menuCard(context, Icons.record_voice_over, 'Tajwid', 'Règles de lecture', TajwidPage()),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: const Column(
                  children: [
                    Text('إِنَّ مَعَ الْعُسْرِ يُسْرًا', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.green)),
                    SizedBox(height: 6),
                    Text('« Certes, avec la difficulté vient la facilité. »', textAlign: TextAlign.center),
                    SizedBox(height: 4),
                    Text('— Sourate Ash-Sharh 94:6', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  selectedItemColor: AppTheme.green,
  unselectedItemColor: Colors.grey,
  type: BottomNavigationBarType.fixed,
  onTap: (i) {
    if (i == 0) return;
    Widget? page;
    if (i == 1) page = PrayerTimesPage();
    if (i == 2) page = QuranPage();
    if (i == 3) page = FavoritesPage();
    if (i == 4) page = ProfilePage();
    if (page != null) Navigator.push(context, MaterialPageRoute(builder: (_) => page!));
  },
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
    BottomNavigationBarItem(icon: Icon(Icons.mosque), label: 'Prière'),
    BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Coran'),
    BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Favoris'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
  ],
),  
    );
  }
  Widget _prayerBig(String name, String time, String sub, bool active) {
    return Container(
      width: 78,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: active ? AppTheme.green : Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Text(name, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(time, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: active ? Colors.white70 : Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }
  Widget _menuCard(BuildContext context, IconData icon, String title, String subtitle, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(padding: const EdgeInsets.all(10), decoration: const BoxDecoration(color: AppTheme.greenLight, shape: BoxShape.circle), child: Icon(icon, color: AppTheme.green)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 10), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
class QuranPage extends StatefulWidget {
  const QuranPage({super.key});
  @override State<QuranPage> createState() => _QuranPageState();
}
class _QuranPageState extends State<QuranPage> {
  String recherche = "";
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Coran - Hors-ligne")),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(decoration: const InputDecoration(hintText: "Rechercher une sourate...", prefixIcon: Icon(Icons.search), border: OutlineInputBorder()), onChanged: (v) => setState(() => recherche = v.toLowerCase()))),
        Expanded(child: ListView.builder(itemCount: 114, itemBuilder: (context, i) {
          int n = i + 1;
          String nomFr = quran.getSurahNameEnglish(n);
          String nomAr = quran.getSurahName(n);
          if (recherche.isNotEmpty && !nomFr.toLowerCase().contains(recherche)) return const SizedBox.shrink();
          return Card(margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: ListTile(
            leading: CircleAvatar(backgroundColor: const Color(0xFF0B4D3A), child: Text("$n", style: const TextStyle(color: Colors.white))),
            title: Text("$n. $nomFr", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${quran.getVerseCount(n)} versets"),
            trailing: Text(nomAr, style: const TextStyle(fontSize: 22)),
            onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => SurahPage(num: n, name: nomFr))); },
          ));
        })),
      ]),
    );
  }
}

class SurahPage extends StatelessWidget {
  final int num; final String name;
  const SurahPage({super.key, required this.num, required this.name});
  @override Widget build(BuildContext context) {
    int count = quran.getVerseCount(num);
    return Scaffold(
      appBar: AppBar(title: Text("$num. $name")),
      body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: count + 1, itemBuilder: (c, i) {
        if (i == 0) {
          return Padding(padding: const EdgeInsets.only(bottom: 20), child: Column(children: [
            Text(quran.getSurahName(num), textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (num != 1 && num != 9) Text(quran.getBasmala(), textAlign: TextAlign.center, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 24)),
            const Divider(),
          ]));
        }
        int v = i;
        return Padding(padding: const EdgeInsets.only(bottom: 16), child: Text("${quran.getVerse(num, v)}  [$v]", textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 24, height: 1.9)));
      }),
    );
  }
}
class FiqhPage extends StatelessWidget {
  const FiqhPage({super.key});
  Future<void> _ouvrirLivre(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
  @override
  Widget build(BuildContext context) {
    final livres = [
      {'titre': 'Al-Akhdari', 'sous': 'Mukhtasar Al-Akhdari - Purification & Prière', 'lang': 'Arabe + Français - Complet', 'url': 'https://fiqhmalikite.fr/livre/mukhtasar-al-akhdari'},
      {'titre': 'Al-Ashmawi', 'sous': 'Muqaddima Al-Ashmawiyya - Débutant', 'lang': 'Arabe + Français - Complet', 'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-ashmawiyya'},
      {'titre': 'Al-Iziyya', 'sous': 'Muqaddima Al-Iziyya - Complet', 'lang': 'Arabe + Français - Complet', 'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-izziyya'},
      {'titre': 'Risala', 'sous': 'Risala de Ibn Abi Zayd - Référence', 'lang': 'Arabe + Français - Complet', 'url': 'https://fiqhmalikite.fr/livre/ar-risala'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Livres de Fiqh'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: livres.length,
        itemBuilder: (context, i) {
          final l = livres[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.book, color: Color(0xFF0B4D3A), size: 32)),
              title: Text(l['titre'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              subtitle: Text('${l['sous']}\n${l['lang']}'),
              trailing: const Icon(Icons.open_in_new, color: Color(0xFFC9A227)),
              onTap: () => _ouvrirLivre(l['url'] as String),
            ),
          );
        },
      ),
    );
  }
}
class HadithPage extends StatefulWidget {
  const HadithPage({super.key});
  @override State<HadithPage> createState() => _HadithPageState();
}
class _HadithPageState extends State<HadithPage> {
  String filtre = 'Tous';
  final List<Map<String, String>> hadiths = [
    {'theme': 'Foi', 'titre': 'Les intentions', 'ar': 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ', 'fr': 'Le Prophète ﷺ a dit : « Les actes ne valent que par les intentions. »', 'source': 'Bukhari n°1 - Muslim n°1907'},
    {'theme': 'Prière', 'titre': 'Priez comme vous m\'avez vu prier', 'ar': 'صَلُّوا كَمَا رَأَيْتُمُونِي أُصَلِّي', 'fr': 'Le Prophète ﷺ a dit : « Priez comme vous m\'avez vu prier. »', 'source': 'Bukhari n°631'},
    {'theme': 'Coran', 'titre': 'Le meilleur d\'entre vous', 'ar': 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ', 'fr': 'Le Prophète ﷺ a dit : « Le meilleur d\'entre vous est celui qui apprend le Coran et l\'enseigne. »', 'source': 'Bukhari n°5027'},
    {'theme': 'Purification', 'titre': 'La pureté est la moitié de la foi', 'ar': 'الطُّهُورُ شَطْرُ الْإِيمَانِ', 'fr': 'Le Prophète ﷺ a dit : « La pureté est la moitié de la foi. »', 'source': 'Muslim n°223'},
    {'theme': 'Ramadan', 'titre': 'Celui qui jeûne Ramadan', 'ar': 'مَنْ صَامَ رَمَضَانَ إِيمَانًا وَاحْتِسَابًا غُفِرَ لَهُ مَا تَقَدَّمَ مِنْ ذَنْبِهِ', 'fr': 'Le Prophète ﷺ a dit : « Celui qui jeûne Ramadan avec foi et en espérant la récompense, ses péchés passés lui sont pardonnés. »', 'source': 'Bukhari n°38 - Muslim n°760'},
    {'theme': 'Jeûne', 'titre': 'Le jeûne est un bouclier', 'ar': 'الصِّيَامُ جُنَّةٌ', 'fr': 'Le Prophète ﷺ a dit : « Le jeûne est un bouclier. Quand l\'un de vous jeûne, qu\'il ne dise pas de gros mots et ne crie pas. »', 'source': 'Bukhari n°1904'},
    {'theme': 'Aumône', 'titre': 'L\'aumône n\'enlève rien', 'ar': 'مَا نَقَصَتْ صَدَقَةٌ مِنْ مَالٍ', 'fr': 'Le Prophète ﷺ a dit : « L\'aumône ne diminue en rien la richesse. »', 'source': 'Muslim n°2588'},
    {'theme': 'Pèlerinage', 'titre': 'Le Hajj accepté', 'ar': 'الْحَجُّ الْمَبْرُورُ لَيْسَ لَهُ جَزَاءٌ إِلَّا الْجَنَّةُ', 'fr': 'Le Prophète ﷺ a dit : « Le Hajj accepté n\'a pas d\'autre récompense que le Paradis. »', 'source': 'Bukhari n°1773 - Muslim n°1349'},
    {'theme': 'Patience', 'titre': 'La patience est une lumière', 'ar': 'وَالصَّبْرُ ضِيَاءٌ', 'fr': 'Le Prophète ﷺ a dit : « La patience est une lumière. »', 'source': 'Muslim n°223'},
    {'theme': 'Repentir', 'titre': 'Allah accepte le repentir', 'ar': 'إِنَّ اللَّهَ يَقْبَلُ تَوْبَةَ الْعَبْدِ مَا لَمْ يُغَرْغِرْ', 'fr': 'Le Prophète ﷺ a dit : « Certes, Allah accepte le repentir du serviteur tant que l\'âme n\'est pas arrivée à la gorge. »', 'source': 'Tirmidhi n°3537'},
    {'theme': 'Invocation', 'titre': 'L\'invocation est l\'adoration', 'ar': 'الدُّعَاءُ هُوَ الْعِبَادَةُ', 'fr': 'Le Prophète ﷺ a dit : « L\'invocation, c\'est l\'adoration. »', 'source': 'Tirmidhi n°3372'},
    {'theme': 'Gratitude', 'titre': 'Celui qui ne remercie pas', 'ar': 'مَنْ لَا يَشْكُرِ النَّاسَ لَا يَشْكُرِ اللَّهَ', 'fr': 'Le Prophète ﷺ a dit : « Celui qui ne remercie pas les gens ne remercie pas Allah. »', 'source': 'Tirmidhi n°1954'},
    {'theme': 'Confiance', 'titre': 'Place ta confiance en Allah', 'ar': 'لَوْ أَنَّكُمْ تَتَوَكَّلُونَ عَلَى اللَّهِ حَقَّ تَوَكُّلِهِ', 'fr': 'Le Prophète ﷺ a dit : « Si vous placiez vraiment votre confiance en Allah, Il vous donnerait votre subsistance comme Il la donne à l\'oiseau qui part le matin le ventre vide et revient le soir le ventre plein. »', 'source': 'Tirmidhi n°2344'},
    {'theme': 'Crainte d\'Allah', 'titre': 'Crains Allah où que tu sois', 'ar': 'اتَّقِ اللَّهَ حَيْثُمَا كُنْتَ', 'fr': 'Le Prophète ﷺ a dit : « Crains Allah où que tu sois. Fais suivre la mauvaise action par une bonne, elle l\'effacera. Et comporte-toi bien avec les gens. »', 'source': 'Tirmidhi n°1987'},
    {'theme': 'Amour d\'Allah', 'titre': 'Les plus aimés d\'Allah', 'ar': 'أَحَبُّ النَّاسِ إِلَى اللَّهِ أَنْفَعُهُمْ لِلنَّاسِ', 'fr': 'Le Prophète ﷺ a dit : « Les gens les plus aimés d\'Allah sont les plus utiles aux gens. »', 'source': 'Tabarani'},
    {'theme': 'Bon comportement', 'titre': 'Je n\'ai été envoyé que...', 'ar': 'إِنَّمَا بُعِثْتُ لِأُتَمِّمَ مَكَارِمَ الْأَخْلَاقِ', 'fr': 'Le Prophète ﷺ a dit : « Je n\'ai été envoyé que pour parfaire les nobles caractères. »', 'source': 'Ahmad n°8952'},
    {'theme': 'Pudeur', 'titre': 'La pudeur est de la foi', 'ar': 'الْحَيَاءُ مِنَ الْإِيمَانِ', 'fr': 'Le Prophète ﷺ a dit : « La pudeur fait partie de la foi, et la foi est au Paradis. »', 'source': 'Bukhari - Muslim'},
    {'theme': 'Vérité', 'titre': 'La véracité mène au bien', 'ar': 'عَلَيْكُمْ بِالصِّدْقِ فَإِنَّ الصِّدْقَ يَهْدِي إِلَى الْبِرِّ', 'fr': 'Le Prophète ﷺ a dit : « Attachez-vous à la véracité, car la véracité mène au bien, et le bien mène au Paradis. »', 'source': 'Bukhari n°6094 - Muslim n°2607'},
    {'theme': 'Humilité', 'titre': 'Celui qui s\'humilie pour Allah', 'ar': 'مَا تَوَاضَعَ أَحَدٌ لِلَّهِ إِلَّا رَفَعَهُ اللَّهُ', 'fr': 'Le Prophète ﷺ a dit : « Personne ne s\'humilie pour Allah sans qu\'Allah l\'élève. »', 'source': 'Muslim n°2588'},
    {'theme': 'Générosité', 'titre': 'Le généreux est proche d\'Allah', 'ar': 'السَّخِيُّ قَرِيبٌ مِنَ اللَّهِ', 'fr': 'Le Prophète ﷺ a dit : « Le généreux est proche d\'Allah, proche du Paradis, proche des gens. »', 'source': 'Tirmidhi n°1961'},
    {'theme': 'Justice', 'titre': 'Les justes seront...', 'ar': 'إِنَّ الْمُقْسِطِينَ عِنْدَ اللَّهِ عَلَى مَنَابِرَ مِنْ نُورٍ', 'fr': 'Le Prophète ﷺ a dit : « Les justes seront auprès d\'Allah sur des chaires de lumière. »', 'source': 'Muslim n°1827'},
    {'theme': 'Miséricorde', 'titre': 'Celui qui ne fait pas miséricorde', 'ar': 'مَنْ لَا يَرْحَمُ لَا يُرْحَمُ', 'fr': 'Le Prophète ﷺ a dit : « Celui qui ne fait pas miséricorde, on ne lui fera pas miséricorde. »', 'source': 'Bukhari n°5997'},
    {'theme': 'Pardon', 'titre': 'Pardonne et tu seras pardonné', 'ar': 'ارْحَمُوا مَنْ فِي الْأَرْضِ يَرْحَمْكُمْ مَنْ فِي السَّمَاءِ', 'fr': 'Le Prophète ﷺ a dit : « Faites miséricorde à ceux qui sont sur terre, Celui qui est au ciel vous fera miséricorde. »', 'source': 'Tirmidhi n°1924'},
    {'theme': 'Parents', 'titre': 'Le Paradis sous les pieds des mères', 'ar': 'الْجَنَّةُ تَحْتَ أَقْدَامِ الْأُمَّهَاتِ', 'fr': 'Le Prophète ﷺ a dit : « Le Paradis est sous les pieds des mères. »', 'source': 'Nassai n°3104'},
    {'theme': 'Famille', 'titre': 'Le meilleur envers sa famille', 'ar': 'خَيْرُكُمْ خَيْرُكُمْ لِأَهْلِهِ', 'fr': 'Le Prophète ﷺ a dit : « Le meilleur d\'entre vous est le meilleur envers sa famille. »', 'source': 'Tirmidhi n°3895'},
    {'theme': 'Mariage', 'titre': 'Ô jeunes, mariez-vous', 'ar': 'يَا مَعْشَرَ الشَّبَابِ مَنِ اسْتَطَاعَ مِنْكُمُ الْبَاءَةَ فَلْيَتَزَوَّجْ', 'fr': 'Le Prophète ﷺ a dit : « Ô jeunes ! Celui d\'entre vous qui en a les moyens, qu\'il se marie. »', 'source': 'Bukhari n°5066 - Muslim n°1400'},
    {'theme': 'Enfants', 'titre': 'Embrassez vos enfants', 'ar': 'مَنْ لَا يَرْحَمُ صَغِيرَنَا', 'fr': 'Le Prophète ﷺ a dit : « Celui qui ne fait pas miséricorde à nos petits ne fait pas partie de nous. »', 'source': 'Tirmidhi n°1919'},
    {'theme': 'Voisin', 'titre': 'Jibril et le voisin', 'ar': 'مَا زَالَ جِبْرِيلُ يُوصِينِي بِالْجَارِ', 'fr': 'Le Prophète ﷺ a dit : « Jibril n\'a cessé de me recommander le voisin au point que j\'ai cru qu\'il allait en faire un héritier. »', 'source': 'Bukhari n°6014'},
    {'theme': 'Amitié', 'titre': 'L\'homme est sur la religion de son ami', 'ar': 'الْمَرْءُ عَلَى دِينِ خَلِيلِهِ', 'fr': 'Le Prophète ﷺ a dit : « L\'homme est sur la religion de son ami. Que chacun regarde qui il prend pour ami. »', 'source': 'Abou Dawoud n°4833'},
    {'theme': 'Fraternité', 'titre': 'Aime pour ton frère', 'ar': 'لَا يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لِأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ', 'fr': 'Le Prophète ﷺ a dit : « Aucun de vous ne croira vraiment jusqu\'à ce qu\'il aime pour son frère ce qu\'il aime pour lui-même. »', 'source': 'Bukhari n°13'},
    {'theme': 'Orphelin', 'titre': 'Moi et celui qui s\'occupe de l\'orphelin', 'ar': 'أَنَا وَكَافِلُ الْيَتِيمِ فِي الْجَنَّةِ هَكَذَا', 'fr': 'Le Prophète ﷺ a dit : « Moi et celui qui s\'occupe de l\'orphelin, nous serons au Paradis comme ça. » Et il joignit ses deux doigts.', 'source': 'Bukhari n°5304'},
    {'theme': 'Pauvre', 'titre': 'Les pauvres entreront avant', 'ar': 'يَدْخُلُ الْفُقَرَاءُ الْجَنَّةَ قَبْلَ الْأَغْنِيَاءِ', 'fr': 'Le Prophète ﷺ a dit : « Les pauvres entreront au Paradis avant les riches de 500 ans. »', 'source': 'Tirmidhi n°2351'},
    {'theme': 'Malade', 'titre': 'Visite le malade', 'ar': 'عُودُوا الْمَرِيضَ', 'fr': 'Le Prophète ﷺ a dit : « Visitez le malade, nourrissez l\'affamé, libérez le prisonnier. »', 'source': 'Bukhari n°5649'},
    {'theme': 'Travail', 'titre': 'Allah aime le travail bien fait', 'ar': 'إِنَّ اللَّهَ يُحِبُّ إِذَا عَمِلَ أَحَدُكُمْ عَمَلًا أَنْ يُتْقِنَهُ', 'fr': 'Le Prophète ﷺ a dit : « Certes, Allah aime que lorsque l\'un de vous fait un travail, il le fasse avec perfection. »', 'source': 'Tabarani'},
    {'theme': 'Commerce', 'titre': 'Le commerçant véridique', 'ar': 'التَّاجِرُ الصَّدُوقُ الْأَمِينُ مَعَ النَّبِيِّينَ', 'fr': 'Le Prophète ﷺ a dit : « Le commerçant véridique et honnête sera avec les prophètes, les véridiques et les martyrs. »', 'source': 'Tirmidhi n°1209'},
    {'theme': 'Science', 'titre': 'Chercher la science', 'ar': 'طَلَبُ الْعِلْمِ فَرِيضَةٌ عَلَى كُلِّ مُسْلِمٍ', 'fr': 'Le Prophète ﷺ a dit : « Chercher la science est une obligation pour chaque musulman. »', 'source': 'Ibn Majah n°224'},
    {'theme': 'Langue', 'titre': 'Dis du bien ou tais-toi', 'ar': 'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الْآخِرِ فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ', 'fr': 'Le Prophète ﷺ a dit : « Celui qui croit en Allah et au Jour Dernier, qu\'il dise du bien ou qu\'il se taise. »', 'source': 'Bukhari n°6018'},
    {'theme': 'Colère', 'titre': 'Ne te fâche pas', 'ar': 'لَا تَغْضَبْ', 'fr': 'Le Prophète ﷺ a dit : « Ne te fâche pas. »', 'source': 'Bukhari n°6116'},
    {'theme': 'Mort', 'titre': 'Souvenez-vous de la mort', 'ar': 'أَكْثِرُوا ذِكْرَ هَاذِمِ اللَّذَّاتِ', 'fr': 'Le Prophète ﷺ a dit : « Souvenez-vous beaucoup de celle qui coupe les plaisirs : la mort. »', 'source': 'Tirmidhi n°2307'},
    {'theme': 'Paradis', 'titre': 'Ce que l\'œil n\'a jamais vu', 'ar': 'فِيهَا مَا لَا عَيْنٌ رَأَتْ وَلَا أُذُنٌ سَمِعَتْ', 'fr': 'Le Prophète ﷺ a dit : « Au Paradis, il y a ce qu\'aucun œil n\'a vu, qu\'aucune oreille n\'a entendu, et qu\'aucun cœur n\'a imaginé. »', 'source': 'Bukhari n°3244 - Muslim n°2824'},
  ];
  @override Widget build(BuildContext context) {
    final filtres = ['Tous', ...hadiths.map((h) => h['theme']!).toSet().toList()];
    final liste = filtre == 'Tous' ? hadiths : hadiths.where((h) => h['theme'] == filtre).toList();
    return Scaffold(
      appBar: AppBar(title: Text('Hadiths - 40 Sujets (${hadiths.length})'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        SizedBox(height: 52, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(8), children: filtres.map((f) { final actif = f == filtre; return Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(f), selected: actif, selectedColor: const Color(0xFF0B4D3A), labelStyle: TextStyle(color: actif ? Colors.white : Colors.black), onSelected: (_) => setState(() => filtre = f))); }).toList())),
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: liste.length, itemBuilder: (context, i) { final h = liste[i]; return Container(margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(20)), child: Text(h['theme']!, style: const TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold, fontSize: 12))), const SizedBox(height: 10), Text(h['titre']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 10), Text(h['ar']!, textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))), const SizedBox(height: 10), Text(h['fr']!, style: const TextStyle(fontSize: 14, height: 1.5)), const SizedBox(height: 8), Text(h['source']!, style: const TextStyle(color: Colors.grey, fontSize: 11, fontStyle: FontStyle.italic))]))); })),
      ]),
    );
  }
}
class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});
  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  double? qibla;
  double? heading;
  @override
  void initState() {
    super.initState();
    _init();
  }
 Future<void> _init() async {
  if (mounted) setState(() => qibla = 66.0);
} 
  @override
  Widget build(BuildContext context) {
    final rotation = qibla != null && heading != null ? (qibla! - heading!) : 0.0;
    return Scaffold(
      appBar: AppBar(title: const Text('Qibla'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Direction de la Kaaba', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text('Ayorou, Niger', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)]),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(angle: rotation * 3.14159 / 180, child: const Icon(Icons.navigation, size: 120, color: Color(0xFF0B4D3A))),
                  const Positioned(top: 12, child: Text('N', style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(qibla == null ? 'Calcul...' : '${qibla!.toStringAsFixed(1)}° depuis le Nord', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
            const SizedBox(height: 10),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text('Tourne ton téléphone jusqu\'à ce que la flèche pointe vers le haut. C\'est la direction de la Mecque.', textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}
class InvocationsPage extends StatefulWidget {
  const InvocationsPage({super.key});
  @override
  State<InvocationsPage> createState() => _InvocationsPageState();
}
class _InvocationsPageState extends State<InvocationsPage> {
  String filtre = 'Tous';
  final List<Map<String,String>> duas = [
    {'cat':'Matin','titre':'Invocation du matin','ar':'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ','fr':'Nous voici au matin, et la royauté appartient à Allah. Louange à Allah, il n\'y a de divinité qu\'Allah, Unique sans associé.','source':'Muslim'},
    {'cat':'Matin','titre':'Ayat Al-Kursi','ar':'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ','fr':'Allah, point de divinité à part Lui, le Vivant, Celui qui subsiste par Lui-même.','source':'Sourate Al-Baqara 255'},
    {'cat':'Repas','titre':'Avant de manger','ar':'بِسْمِ اللَّهِ وَعَلَى بَرَكَةِ اللَّهِ','fr':'Au nom d\'Allah et par la bénédiction d\'Allah.','source':'Abu Dawud'},
    {'cat':'Repas','titre':'Après avoir mangé','ar':'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا','fr':'Louange à Allah qui nous a nourris et abreuvés.','source':'Tirmidhi'},
    {'cat':'Sommeil','titre':'Avant de dormir','ar':'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا','fr':'En Ton nom, Ô Allah, je meurs et je vis.','source':'Bukhari'},
    {'cat':'Sommeil','titre':'En se réveillant','ar':'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا','fr':'Louange à Allah qui nous a fait revivre après nous avoir fait mourir.','source':'Bukhari'},
    {'cat':'Voyage','titre':'Invocation du voyage','ar':'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا','fr':'Gloire à Celui qui a mis ceci à notre service, alors que nous n\'étions pas capables de le dompter.','source':'Coran 43:13'},
    {'cat':'Quotidien','titre':'En entrant à la maison','ar':'بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا','fr':'Au nom d\'Allah nous entrons, et au nom d\'Allah nous sortons.','source':'Abu Dawud'},
    {'cat':'Quotidien','titre':'En sortant de la maison','ar':'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ','fr':'Au nom d\'Allah, je place ma confiance en Allah. Il n\'y a de force et de puissance qu\'en Allah.','source':'Abu Dawud'},
    {'cat':'Quotidien','titre':'Pour ses parents','ar':'رَبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا','fr':'Seigneur, fais-leur miséricorde comme ils m\'ont élevé tout petit.','source':'Coran 17:24'},
  ];
  @override
  Widget build(BuildContext context) {
    final cats = ['Tous','Matin','Repas','Sommeil','Voyage','Quotidien'];
    final liste = filtre == 'Tous' ? duas : duas.where((d) => d['cat'] == filtre).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Invocations'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        SizedBox(height: 52, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(8), children: cats.map((c) {
          final actif = c == filtre;
          return Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: actif, selectedColor: const Color(0xFF0B4D3A), labelStyle: TextStyle(color: actif ? Colors.white : Colors.black), onSelected: (_) => setState(() => filtre = c)));
        }).toList())),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: liste.length, itemBuilder: (context, i) { final d = liste[i]; return Card(margin: const EdgeInsets.only(bottom: 12), child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(d['titre']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))), const SizedBox(height: 8), Text(d['ar']!, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 20)), const SizedBox(height: 8), Text(d['fr']!), const SizedBox(height: 6), Text(d['source']!, style: const TextStyle(color: Colors.grey, fontSize: 12))]))); })),
      ]),
    );
  }
}
    
class _CalendarPageState extends State<CalendarPage> {
  DateTime mois = DateTime(DateTime.now().year, DateTime.now().month, 1);
  String hijri = 'Chargement...';
  final Map<String,String> fetes = {
    '2026-2-17':'Ramadan',
    '2026-3-20':'Aïd Fitr',
    '2026-5-27':'Aïd Adha',
    '2026-6-16':'An Hijri',
    '2026-6-26':'Achoura',
    '2026-8-26':'Mawlid',
    '2027-2-6':'Ramadan',
  };
  @override
  void initState() { super.initState(); _loadHijri(); }
  void _loadHijri() {
  final now = DateTime.now();
  final h = HijriCalendar.fromDate(now);
  if (mounted) setState(() => hijri = '${h.hDay} ${h.longMonthName} ${h.hYear} AH');
  }
  
  @override
  Widget build(BuildContext context) {
    final nomsMois = ['Janvier','Février','Mars','Avril','Mai','Juin','Juillet','Août','Septembre','Octobre','Novembre','Décembre'];
    final premier = DateTime(mois.year, mois.month, 1);
    final debut = (premier.weekday + 6) % 7;
    final joursDansMois = DateTime(mois.year, mois.month + 1, 0).day;
    final auj = DateTime.now();
    return Scaffold(
      appBar: AppBar(title: const Text('Calendrier'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        Container(padding: const EdgeInsets.all(16), color: const Color(0xFF0B4D3A), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white), onPressed: () => setState(() => mois = DateTime(mois.year, mois.month - 1, 1))),
          Column(children: [Text('${nomsMois[mois.month-1]} ${mois.year}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text(hijri, style: const TextStyle(color: Colors.white70, fontSize: 12))]),
          IconButton(icon: const Icon(Icons.arrow_forward_ios, color: Colors.white), onPressed: () => setState(() => mois = DateTime(mois.year, mois.month + 1, 1))),
        ])),
        Padding(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: ['LUN','MAR','MER','JEU','VEN','SAM','DIM'].map((j) => Text(j, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12))).toList())),
        Expanded(child: GridView.builder(padding: const EdgeInsets.all(8), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 6, crossAxisSpacing: 6), itemCount: debut + joursDansMois, itemBuilder: (context, i) {
          if (i < debut) return const SizedBox();
          final jour = i - debut + 1;
          final key = '${mois.year}-${mois.month}-$jour';
          final estFete = fetes.containsKey(key);
          final estAuj = auj.year == mois.year && auj.month == mois.month && auj.day == jour;
          return Container(decoration: BoxDecoration(color: estFete ? const Color(0xFF0B4D3A) : estAuj ? const Color(0xFFE6F2ED) : Colors.white, borderRadius: BorderRadius.circular(12), border: estAuj ? Border.all(color: const Color(0xFF0B4D3A), width: 2) : null), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('$jour', style: TextStyle(fontWeight: FontWeight.bold, color: estFete ? Colors.white : Colors.black)), if (estFete) Text(fetes[key]!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 7))]));
        })),
        Padding(padding: const EdgeInsets.all(16), child: Row(children: [Container(width: 16, height: 16, decoration: BoxDecoration(color: const Color(0xFF0B4D3A), borderRadius: BorderRadius.circular(4))), const SizedBox(width: 8), const Text('Fête islamique', style: TextStyle(fontSize: 12))])),
      ]),
    );
  }
}                                  
  
  class TajwidPage extends StatefulWidget {
  const TajwidPage({super.key});
  @override
  State<TajwidPage> createState() => _TajwidPageState();
}
class _TajwidPageState extends State<TajwidPage> {
  int index = 0;
  final List<Map<String,String>> regles = [
    {'titre':'1. Al-Izhar - La clarté','ar':'إِظْهَار','fr':'Quand après le Noon Sakinah ou Tanwin vient une lettre de la gorge (ء ه ع ح غ خ), on prononce le Noon clairement, sans ghunna.\n\nExemple : مِنْ خَيْرٍ','ex':'مِنْ خَيْرٍ'},
    {'titre':'2. Al-Idgham - La fusion','ar':'إِدْغَام','fr':'Quand après le Noon vient ي ر م ل و ن, on fusionne les deux lettres. Avec ghunna pour ي ن م و, sans ghunna pour ل ر.\n\nExemple : مَنْ يَعْمَلْ','ex':'مَنْ يَعْمَلْ'},
    {'titre':'3. Al-Iqlab - La conversion','ar':'إِقْلَاب','fr':'Quand après le Noon vient la lettre ب, on transforme le Noon en Mim avec ghunna.\n\nExemple : مِنْ بَعْدِ','ex':'مِنْ بَعْدِ'},
    {'titre':'4. Al-Ikhfa - Le camouflage','ar':'إِخْفَاء','fr':'Pour les 15 autres lettres, on cache le Noon, entre Izhar et Idgham, avec ghunna de 2 temps.\n\nExemple : مِنْ شَرِّ','ex':'مِنْ شَرِّ'},
    {'titre':'5. Al-Madd - L\'allongement','ar':'مَدّ','fr':'Madd Tabii : 2 temps. Madd Muttasil / Munfasil : 4 à 5 temps. Madd Lazim : 6 temps.\n\nExemple : قَالَ - جَاءَ','ex':'قَالَ - جَاءَ'},
    {'titre':'6. Al-Qalqalah - La résonance','ar':'قَلْقَلَة','fr':'Les lettres ق ط ب ج د, quand elles sont sakinah, on les fait rebondir.\n\nExemple : قُلْ - أَحَدٌ','ex':'قُلْ - أَحَدٌ'},
    {'titre':'7. Ghunna - Le nasillement','ar':'غُنَّة','fr':'Le son qui sort du nez, 2 temps, pour le Noon et Mim avec Shadda.\n\nExemple : إِنَّ - ثُمَّ','ex':'إِنَّ - ثُمَّ'},
    {'titre':'8. Tafkhim & Tarqiq','ar':'تَفْخِيم','fr':'Lettres lourdes : خ ص ض غ ط ق ظ - on remplit la bouche. Les autres sont légères.\n\nExemple : خَالِدِينَ','ex':'خَالِدِينَ'},
  ];
  @override
  Widget build(BuildContext context) {
    final r = regles[index];
    return Scaffold(
      appBar: AppBar(title: const Text('Tajwid'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        SizedBox(height: 56, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(8), children: List.generate(regles.length, (i) => Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text('${i+1}'), selected: i == index, selectedColor: const Color(0xFF0B4D3A), labelStyle: TextStyle(color: i == index ? Colors.white : Colors.black), onSelected: (_) => setState(() => index = i)))))),
        Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Text(r['ar']!, style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A)))),
          const SizedBox(height: 16),
          Text(r['titre']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(r['fr']!, style: const TextStyle(fontSize: 16, height: 1.6)),
          const SizedBox(height: 20),
          Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(16)), child: Text(r['ex']!, textAlign: TextAlign.center, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A)))),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            if (index > 0) ElevatedButton(onPressed: () => setState(() => index--), child: const Text('Précédent')),
            if (index < regles.length - 1) ElevatedButton(onPressed: () => setState(() => index++), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white), child: const Text('Suivant')),
          ]),
        ]))),
      ]),
    );
  }
}                                       
class MosquePage extends StatefulWidget {
  const MosquePage({super.key});
  @override
  State<MosquePage> createState() => _MosquePageState();
}
class _MosquePageState extends State<MosquePage> {
  String recherche = '';
  final List<Map<String,String>> mosquees = [
    {'nom':'Grande Mosquée d\'Ayorou','lieu':'Centre-ville, Ayorou','desc':'Grande mosquée principale - Prière du Vendredi - Capacité 2000','dist':'Centre'},
    {'nom':'Mosquée du Marché','lieu':'Marché d\'Ayorou','desc':'Petite mosquée près du marché - 5 prières par jour','dist':'500m'},
    {'nom':'Mosquée de Tillabéri','lieu':'Tillabéri ville','desc':'Grande mosquée de Tillabéri - Vendredi','dist':'85 km'},
    {'nom':'Grande Mosquée de Niamey','lieu':'Quartier Plateau, Niamey','desc':'La plus grande du Niger - Vendredi - Capacité 10000','dist':'210 km'},
    {'nom':'Mosquée de Téra','lieu':'Téra','desc':'Mosquée principale de Téra','dist':'120 km'},
    {'nom':'Mosquée de Gotheye','lieu':'Gotheye','desc':'Mosquée principale de Gotheye','dist':'70 km'},
  ];
  @override
  Widget build(BuildContext context) {
    final liste = mosquees.where((m) => m['nom']!.toLowerCase().contains(recherche.toLowerCase()) || m['lieu']!.toLowerCase().contains(recherche.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Mosquées à proximité'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: TextField(decoration: InputDecoration(hintText: 'Rechercher une mosquée...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)), filled: true, fillColor: Colors.white), onChanged: (v) => setState(() => recherche = v))),
        Expanded(child: ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: liste.length, itemBuilder: (context, i) {
          final m = liste[i];
          return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [
            Container(width: 56, height: 56, decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.mosque, color: Color(0xFF0B4D3A), size: 30)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m['nom']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), Text(m['lieu']!, style: const TextStyle(color: Colors.grey, fontSize: 12)), const SizedBox(height: 4), Text(m['desc']!, style: const TextStyle(fontSize: 12))])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF0B4D3A), borderRadius: BorderRadius.circular(20)), child: Text(m['dist']!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
          ]));
        })),
      ]),
    );
  }
}
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
  int count = 0;
  int total = 0;
  String dhikr = 'SubhanAllah';
  final Map<String,String> dhikrs = {
    'SubhanAllah':'سُبْحَانَ اللَّهِ',
    'Alhamdulillah':'الْحَمْدُ لِلَّهِ',
    'Allahu Akbar':'اللَّهُ أَكْبَرُ',
    'Astaghfirullah':'أَسْتَغْفِرُ اللَّهَ',
    'La ilaha illa Allah':'لَا إِلَهَ إِلَّا اللَّهُ',
  };
  @override
  void initState() {
    super.initState();
    _load();
  }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() {
      count = prefs.getInt('tasbih_count') ?? 0;
      total = prefs.getInt('tasbih_total') ?? 0;
    });
  }
  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('tasbih_count', count);
    await prefs.setInt('tasbih_total', total);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasbih'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white, actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () { setState(() { count = 0; }); _save(); })]),
      body: Column(children: [
        SizedBox(height: 56, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(8), children: dhikrs.keys.map((k) {
          final actif = k == dhikr;
          return Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(k), selected: actif, selectedColor: const Color(0xFF0B4D3A), labelStyle: TextStyle(color: actif ? Colors.white : Colors.black), onSelected: (_) => setState(() { dhikr = k; count = 0; })));
        }).toList())),
        Expanded(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(dhikrs[dhikr]!, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
          const SizedBox(height: 8),
          Text(dhikr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          Text('$count', style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
          const Text('Total du jour', style: TextStyle(color: Colors.grey)),
          Text('$total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          GestureDetector(
            onTap: () { setState(() { count++; total++; }); _save(); },
            child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF0B4D3A), boxShadow: [BoxShadow(color: const Color(0xFF0B4D3A).withOpacity(0.3), blurRadius: 20, spreadRadius: 5)]), child: const Center(child: Text('TAP', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)))),
          ),
          const SizedBox(height: 16),
          const Text('Touche le cercle pour compter', style: TextStyle(color: Colors.grey)),
        ]))),
      ]),
    );
  }
}
class _SimplePage extends StatelessWidget {
  final String title; final String text;
  const _SimplePage(this.title, this.text);
  @override Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: AppTheme.green, foregroundColor: Colors.white),
      body: Center(child: Padding(padding: const EdgeInsets.all(20), child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)))),
    );
  }
}
class PrayerTimesPage extends StatefulWidget {
  const PrayerTimesPage({super.key});
  @override State<PrayerTimesPage> createState() => _PrayerTimesPageState();
}
class _PrayerTimesPageState extends State<PrayerTimesPage> {
  String pays = 'Niger';
  String ville = 'Ayorou';
  final Map<String, Map<String, List<double>>> data = {
    'Niger': {
      'Ayorou': [14.73, 0.92],
      'Niamey': [13.51, 2.11],
      'Dosso': [13.04, 3.19],
      'Tillabéri': [14.21, 1.45],
      'Téra': [14.01, 0.75],
      'Gotheye': [13.85, 1.00],
    },
    'Nigeria': {
      'Sokoto': [13.06, 5.24],
      'Kano': [12.00, 8.52],
      'Abuja': [9.08, 7.49],
    },
    'Mali': {
      'Gao': [16.27, -0.04],
      'Bamako': [12.64, -8.00],
      'Tombouctou': [16.77, -3.00],
    },
    'Burkina Faso': {
      'Ouagadougou': [12.37, -1.52],
      'Dori': [14.03, -0.03],
    },
  };

  String fmt(DateTime d) => DateFormat('HH:mm').format(d);

  @override Widget build(BuildContext context) {
    final coords = data[pays]![ville]!;
    final params = adhan.CalculationMethod.muslim_world_league.getParameters();
    final pt = adhan.PrayerTimes(adhan.Coordinates(coords[0], coords[1]), adhan.DateComponents.from(DateTime.now()), params);
    final prieres = {'Fajr': pt.fajr, 'Lever': pt.sunrise, 'Dhuhr': pt.dhuhr, 'Asr': pt.asr, 'Maghrib': pt.maghrib, 'Isha': pt.isha};
    return Scaffold(
      appBar: AppBar(title: const Text('Horaires de Prière'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: Row(children: [
          Expanded(child: DropdownButton<String>(value: pays, isExpanded: true, items: data.keys.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(), onChanged: (v) { if (v == null) return; setState(() { pays = v; ville = data[v]!.keys.first; }); })),
          const SizedBox(width: 12),
          Expanded(child: DropdownButton<String>(value: ville, isExpanded: true, items: data[pays]!.keys.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) { if (v == null) return; setState(() => ville = v); })),
        ])),
        Text('$ville - $pays', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
        const SizedBox(height: 8),
        const Text('Méthode : Ligue Islamique Mondiale - Calcul local, sans internet', style: TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 12),
        Expanded(child: ListView(children: prieres.entries.map((e) => Card(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: ListTile(leading: const Icon(Icons.mosque, color: Color(0xFF0B4D3A)), title: Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold)), trailing: Text(fmt(e.value), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))))).toList())),
      ]),
    );
  }
}
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Favoris'), backgroundColor: AppTheme.green, foregroundColor: Colors.white), body: const Center(child: Padding(padding: EdgeInsets.all(20), child: Text('Pas encore de favoris.\nAppuie sur le coeur dans le Coran pour ajouter ici.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16)))));
  }
}
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Profil'), backgroundColor: AppTheme.green, foregroundColor: Colors.white), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [const CircleAvatar(radius: 50, backgroundColor: Color(0xFF0B4D3A), child: Icon(Icons.person, size: 60, color: Colors.white)), const SizedBox(height: 16), const Text('Utilisateur', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Text('Ayorou, Niger', style: TextStyle(color: Colors.grey)), const SizedBox(height: 20), ListTile(leading: const Icon(Icons.location_on), title: const Text('Ville'), subtitle: const Text('Ayorou')), ListTile(leading: const Icon(Icons.language), title: const Text('Langue'), subtitle: const Text('Français'))])));
  }
}


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override State<SettingsPage> createState() => _SettingsPageState();
}
class _SettingsPageState extends State<SettingsPage> {
  String pays = 'Niger';
  String ville = 'Niamey';
  String methode = 'Muslim World League';
  bool azanFajr = true, azanDhuhr = true, azanAsr = true, azanMaghrib = true, azanIsha = true;
  bool notifHadith = true;
  final Map<String, List<String>> villes = {
    'Niger': ['Niamey', 'Ayorou', 'Tillabéri', 'Dosso', 'Maradi', 'Zinder', 'Tahoua', 'Agadez'],
    'Mali': ['Bamako', 'Kayes', 'Ségou', 'Mopti'],
    'Burkina Faso': ['Ouagadougou', 'Bobo-Dioulasso'],
    'Nigeria': ['Kano', 'Abuja', 'Lagos', 'Sokoto'],
    'France': ['Paris', 'Lyon', 'Marseille'],
  };
  @override void initState() { super.initState(); _charger(); }
  Future<void> _charger() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      pays = p.getString('pays') ?? 'Niger';
      ville = p.getString('ville') ?? 'Niamey';
      methode = p.getString('methode') ?? 'Muslim World League';
      azanFajr = p.getBool('azanFajr') ?? true;
      azanDhuhr = p.getBool('azanDhuhr') ?? true;
      azanAsr = p.getBool('azanAsr') ?? true;
      azanMaghrib = p.getBool('azanMaghrib') ?? true;
      azanIsha = p.getBool('azanIsha') ?? true;
      notifHadith = p.getBool('notifHadith') ?? true;
    });
  }
  Future<void> _sauver() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('pays', pays);
    await p.setString('ville', ville);
    await p.setString('methode', methode);
    await p.setBool('azanFajr', azanFajr);
    await p.setBool('azanDhuhr', azanDhuhr);
    await p.setBool('azanAsr', azanAsr);
    await p.setBool('azanMaghrib', azanMaghrib);
    await p.setBool('azanIsha', azanIsha);
    await p.setBool('notifHadith', notifHadith);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Paramètres enregistrés ✅')));
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('📍 Localisation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(value: pays, decoration: const InputDecoration(labelText: 'Pays', border: OutlineInputBorder()), items: villes.keys.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() { pays = v!; ville = villes[v]!.first; })),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(value: ville, decoration: const InputDecoration(labelText: 'Ville', border: OutlineInputBorder()), items: villes[pays]!.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => ville = v!)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(value: methode, decoration: const InputDecoration(labelText: 'Méthode de calcul', border: OutlineInputBorder()), items: const [DropdownMenuItem(value: 'Muslim World League', child: Text('Muslim World League')), DropdownMenuItem(value: 'Egyptian', child: Text('Egyptian - Égypte')), DropdownMenuItem(value: 'Diyanet', child: Text('Diyanet - Turquie'))], onChanged: (v) => setState(() => methode = v!)),
        const SizedBox(height: 20),
        const Text('🔔 Azan à l\'heure de prière', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        SwitchListTile(title: const Text('Azan Fajr'), value: azanFajr, onChanged: (v) => setState(() => azanFajr = v)),
        SwitchListTile(title: const Text('Azan Dhuhr'), value: azanDhuhr, onChanged: (v) => setState(() => azanDhuhr = v)),
        SwitchListTile(title: const Text('Azan Asr'), value: azanAsr, onChanged: (v) => setState(() => azanAsr = v)),
        SwitchListTile(title: const Text('Azan Maghrib'), value: azanMaghrib, onChanged: (v) => setState(() => azanMaghrib = v)),
        SwitchListTile(title: const Text('Azan Isha'), value: azanIsha, onChanged: (v) => setState(() => azanIsha = v)),
        SwitchListTile(title: const Text('Rappel Hadith avant chaque prière'), value: notifHadith, onChanged: (v) => setState(() => notifHadith = v)),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _sauver, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)), child: const Text('Enregistrer')),
      ]),
    );
  }
}

class TajwidPage extends StatefulWidget {
  const TajwidPage({super.key});
  @override State<TajwidPage> createState() => _TajwidPageState();
}
class _TajwidPageState extends State<TajwidPage> {
  double taille = 24;
  bool afficherTraduction = true;
  final regles = [
    {'titre': '1. Nun Sakinah - Idhar', 'ex': 'مِنْ خَيْرٍ', 'desc': 'Après Nun Sakinah vient : ء ه ع ح غ خ, on prononce clairement.'},
    {'titre': '2. Idgham avec Ghunna', 'ex': 'مَنْ يَعْمَلْ', 'desc': 'Après Nun Sakinah, si vient : ي ن م و, on fusionne avec ghunna 2 temps.'},
    {'titre': '3. Iqlab', 'ex': 'مِنْ بَعْدِ', 'desc': 'Si après Nun Sakinah vient ب, on transforme Nun en Mim avec ghunna.'},
    {'titre': '4. Ikhfa', 'ex': 'مِنْ شَرِّ', 'desc': 'Pour les 15 autres lettres, on cache le Nun avec ghunna.'},
    {'titre': '5. Mim Sakinah - Ikhfa Shafawi', 'ex': 'هُمْ بِهِ', 'desc': 'Si après Mim Sakinah vient ب, on cache avec ghunna.'},
    {'titre': '6. Qalqalah', 'ex': 'قُطْبُ جَدٍ', 'desc': 'Lettres : ق ط ب ج د. Quand elles ont soukoun, elles rebondissent.'},
    {'titre': '7. Madd', 'ex': 'قَالَ - يَقُولُ', 'desc': 'Alif, Waw, Ya après fatha, damma, kasra : on prolonge 2 temps.'},
    {'titre': '8. Ghunna', 'ex': 'إِنَّ - ثُمَّ', 'desc': 'Nun ou Mim avec shadda : ghunna 2 temps, obligatoire.'},
  ];
  final lettres = [
    {'l': 'ا', 'nom': 'Alif', 'son': 'A', 'sortie': 'Fond de la gorge'},
    {'l': 'ب', 'nom': 'Ba', 'son': 'B', 'sortie': 'Les 2 lèvres'},
    {'l': 'ت', 'nom': 'Ta', 'son': 'T', 'sortie': 'Bout de la langue + dents'},
    {'l': 'ث', 'nom': 'Tha', 'son': 'Th (think)', 'sortie': 'Bout de la langue entre les dents'},
    {'l': 'ج', 'nom': 'Jim', 'son': 'Dj', 'sortie': 'Milieu de la langue'},
    {'l': 'ح', 'nom': 'Ha', 'son': 'H profond', 'sortie': 'Milieu de la gorge'},
    {'l': 'خ', 'nom': 'Kha', 'son': 'Kh (râcler)', 'sortie': 'Fond de la gorge'},
    {'l': 'د', 'nom': 'Dal', 'son': 'D', 'sortie': 'Bout de la langue + dents'},
    {'l': 'ذ', 'nom': 'Dhal', 'son': 'Dh (this)', 'sortie': 'Bout de la langue entre les dents'},
    {'l': 'ر', 'nom': 'Ra', 'son': 'R roulé', 'sortie': 'Bout de la langue'},
    {'l': 'ز', 'nom': 'Zay', 'son': 'Z', 'sortie': 'Bout de la langue + dents'},
    {'l': 'س', 'nom': 'Sin', 'son': 'S', 'sortie': 'Bout de la langue + dents'},
    {'l': 'ش', 'nom': 'Shin', 'son': 'Ch', 'sortie': 'Milieu de la langue'},
    {'l': 'ص', 'nom': 'Sad', 'son': 'S épais', 'sortie': 'Bout de la langue + dents'},
    {'l': 'ض', 'nom': 'Dad', 'son': 'D épais', 'sortie': 'Côté de la langue'},
    {'l': 'ط', 'nom': 'Ta', 'son': 'T épais', 'sortie': 'Bout de la langue + dents'},
    {'l': 'ظ', 'nom': 'Za', 'son': 'Z épais', 'sortie': 'Bout de la langue entre les dents'},
    {'l': 'ع', 'nom': 'Ayn', 'son': 'Ayn profond', 'sortie': 'Milieu de la gorge'},
    {'l': 'غ', 'nom': 'Ghayn', 'son': 'Gh (r)', 'sortie': 'Fond de la gorge'},
    {'l': 'ف', 'nom': 'Fa', 'son': 'F', 'sortie': 'Lèvre + dents'},
    {'l': 'ق', 'nom': 'Qaf', 'son': 'Q profond', 'sortie': 'Fond de la langue'},
    {'l': 'ك', 'nom': 'Kaf', 'son': 'K', 'sortie': 'Fond de la langue'},
    {'l': 'ل', 'nom': 'Lam', 'son': 'L', 'sortie': 'Bout de la langue'},
    {'l': 'م', 'nom': 'Mim', 'son': 'M', 'sortie': 'Les 2 lèvres'},
    {'l': 'ن', 'nom': 'Nun', 'son': 'N', 'sortie': 'Bout de la langue'},
    {'l': 'و', 'nom': 'Waw', 'son': 'W / Ou', 'sortie': 'Les 2 lèvres rondes'},
    {'l': 'ه', 'nom': 'Ha', 'son': 'H léger', 'sortie': 'Fond de la gorge'},
    {'l': 'ي', 'nom': 'Ya', 'son': 'Y / I', 'sortie': 'Milieu de la langue'},
  ];
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tajwid - Règles'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(children: [
        Container(padding: const EdgeInsets.all(12), color: const Color(0xFFE6F2ED), child: Column(children: [
          Row(children: [const Text('Taille arabe : ', style: TextStyle(fontWeight: FontWeight.bold)), Expanded(child: Slider(value: taille, min: 18, max: 34, divisions: 8, onChanged: (v) => setState(() => taille = v)))]),
          SwitchListTile(title: const Text('Afficher la traduction'), value: afficherTraduction, onChanged: (v) => setState(() => afficherTraduction = v)),
        ])),
        Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
          ...regles.map((r) => Container(margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(r['titre']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0B4D3A))), const SizedBox(height: 8), Text(r['ex']!, textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: TextStyle(fontSize: taille, fontWeight: FontWeight.bold)), if (afficherTraduction) ...[const SizedBox(height: 8), Text(r['desc']!, style: const TextStyle(fontSize: 14, height: 1.5))]]))),
          const SizedBox(height: 10),
          const Text('📖 Les 28 Lettres Arabes - Alphabet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0B4D3A))),
          const SizedBox(height: 4),
          const Text('Apprends chaque lettre, son nom, son son et d\'où elle sort (Makhraj).', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 12),
          ...lettres.map((e) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [Container(width: 56, height: 56, decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(28)), child: Center(child: Text(e['l']!, style: TextStyle(fontSize: taille, fontWeight: FontWeight.bold, color: const Color(0xFF0B4D3A))))), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(e['nom']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)), Text('Son : ${e['son']!}', style: const TextStyle(fontSize: 13)), Text('Sortie : ${e['sortie']!}', style: const TextStyle(fontSize: 12, color: Colors.grey))]))]))),
        ])),
      ]),
    );
  }
}
