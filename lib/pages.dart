import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as Math;
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';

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
                  IconButton(onPressed: () {}, icon: const Icon(Icons.settings, color: AppTheme.green)),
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
  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  final List<Map<String, dynamic>> sourates = [
    {'n': 1, 'nom': 'Al-Fatiha', 'ar': 'الفاتحة', 'versets': 7, 'type': 'Mecquoise'},
    {'n': 2, 'nom': 'Al-Baqara', 'ar': 'البقرة', 'versets': 286, 'type': 'Médinoise'},
    {'n': 3, 'nom': 'Al-Imran', 'ar': 'آل عمران', 'versets': 200, 'type': 'Médinoise'},
    {'n': 4, 'nom': 'An-Nisa', 'ar': 'النساء', 'versets': 176, 'type': 'Médinoise'},
    {'n': 5, 'nom': 'Al-Maida', 'ar': 'المائدة', 'versets': 120, 'type': 'Médinoise'},
    {'n': 6, 'nom': "Al-An'am", 'ar': 'الأنعام', 'versets': 165, 'type': 'Mecquoise'},
    {'n': 7, 'nom': "Al-A'raf", 'ar': 'الأعراف', 'versets': 206, 'type': 'Mecquoise'},
    {'n': 8, 'nom': "Al-Anfal", 'ar': 'الأنفال', 'versets': 75, 'type': 'Médinoise'},
    {'n': 9, 'nom': 'At-Tawba', 'ar': 'التوبة', 'versets': 129, 'type': 'Médinoise'},
    {'n': 10, 'nom': 'Yunus', 'ar': 'يونس', 'versets': 109, 'type': 'Mecquoise'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coran - Hafs'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(16)),
            child: const Column(
              children: [
                Icon(Icons.wifi_off, color: Color(0xFF0B4D3A)),
                SizedBox(height: 8),
                Text('Lecture hors-ligne', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text('Ouvre une sourate 1 fois avec internet, elle reste enregistrée après.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 114,
              itemBuilder: (context, index) {
                int num = index + 1;
                String nom = num <= sourates.length ? sourates[index]['nom'] : 'Sourate $num';
                String ar = num <= sourates.length ? sourates[index]['ar'] : 'سورة';
                int v = num <= sourates.length ? sourates[index]['versets'] : 0;
                return ListTile(
                  leading: CircleAvatar(backgroundColor: const Color(0xFFE6F2ED), child: Text('$num', style: const TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold))),
                  title: Text('$nom', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(v == 0 ? 'Ouvrir pour voir le texte complet' : '$v versets - Ouvrir pour voir le texte complet'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [Text(ar, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))), const SizedBox(width: 8), const Icon(Icons.arrow_forward_ios, size: 14)]),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuranDetailPage(num: num, nom: nom))),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
class QuranDetailPage extends StatefulWidget {
  final int num; final String nom;
  const QuranDetailPage({super.key, required this.num, required this.nom});
  @override
  State<QuranDetailPage> createState() => _QuranDetailPageState();
}

class _QuranDetailPageState extends State<QuranDetailPage> {
  List<dynamic> ayahs = [];
  List<dynamic> ayahsFr = [];
  bool loading = true;
  bool offline = false;
  String message = '';

  @override
  void initState() { super.initState(); _charger(); }

  Future<String> _get(String url) async {
    final client = HttpClient();
    final req = await client.getUrl(Uri.parse(url));
    final res = await req.close();
    return await res.transform(utf8.decoder).join();
  }

  Future<void> _charger() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'quran_surah_${widget.num}';
    final keyFr = 'quran_surah_${widget.num}_fr';
    try {
      String data = await _get('https://api.alquran.cloud/v1/surah/${widget.num}/quran-uthmani');
      String dataFr = await _get('https://api.alquran.cloud/v1/surah/${widget.num}/fr.hamidullah');
      await prefs.setString(key, data);
      await prefs.setString(keyFr, dataFr);
      final j = jsonDecode(data)['data']['ayahs'] as List;
      final jFr = jsonDecode(dataFr)['data']['ayahs'] as List;
      setState(() { ayahs = j; ayahsFr = jFr; loading = false; offline = false; message = 'Enregistré pour hors-ligne ✅'; });
    } catch (e) {
      final cache = prefs.getString(key);
      final cacheFr = prefs.getString(keyFr);
      if (cache != null && cacheFr != null) {
        final j = jsonDecode(cache)['data']['ayahs'] as List;
        final jFr = jsonDecode(cacheFr)['data']['ayahs'] as List;
        setState(() { ayahs = j; ayahsFr = jFr; loading = false; offline = true; message = 'Lecture hors-ligne - sans internet'; });
      } else {
        setState(() { loading = false; message = 'Pas de connexion. Ouvre cette sourate 1 fois avec internet pour la sauvegarder.'; });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.num}. ${widget.nom}'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: loading ? const Center(child: CircularProgressIndicator(color: Color(0xFF0B4D3A)))
        : ayahs.isEmpty ? Center(child: Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.wifi_off, size: 48, color: Colors.grey), const SizedBox(height: 12), Text(message, textAlign: TextAlign.center), const SizedBox(height: 16), ElevatedButton(onPressed: () { setState(() { loading = true; }); _charger(); }, child: const Text('Réessayer'))])) )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: ayahs.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) {
                return Container(margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: offline ? Colors.orange.shade50 : const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(12)), child: Text(message, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)));
              }
              final a = ayahs[i - 1];
              final f = ayahsFr.length >= i ? ayahsFr[i - 1] : {'text': ''};
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Row(children: [CircleAvatar(radius: 14, backgroundColor: const Color(0xFFE6F2ED), child: Text('${a['numberInSurah']}', style: const TextStyle(fontSize: 12, color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold)))]),
                  const SizedBox(height: 8),
                  Text(a['text'] ?? '', textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 24, height: 1.8, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(f['text'] ?? '', style: const TextStyle(fontSize: 14, color: Colors.black87)),
                ]),
              );
            },
          ),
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
  @override
  State<HadithPage> createState() => _HadithPageState();
}

class _HadithPageState extends State<HadithPage> {
  String filtre = 'Tous';
  final List<Map<String, String>> hadiths = [
    {
      'calife': 'Omar ibn Al-Khattab',
      'titre': 'Les actes ne valent que par les intentions',
      'ar': 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
      'fr': 'Les actes ne valent que par les intentions. Chacun aura selon ce qu\'il a eu comme intention.',
      'source': 'Bukhari n°1 - Muslim n°1907',
    },
    {
      'calife': 'Abou Bakr As-Siddiq',
      'titre': 'Ne méprise pas le bien',
      'ar': 'لَا تَحْقِرَنَّ مِنَ الْمَعْرُوفِ شَيْئًا',
      'fr': 'Ne méprise aucune bonne action, même si c\'est de rencontrer ton frère avec un visage souriant.',
      'source': 'Muslim n°2626',
    },
    {
      'calife': 'Othman ibn Affan',
      'titre': 'Le meilleur d\'entre vous',
      'ar': 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
      'fr': 'Le meilleur d\'entre vous est celui qui apprend le Coran et l\'enseigne.',
      'source': 'Bukhari n°5027',
    },
    {
      'calife': 'Ali ibn Abi Talib',
      'titre': 'La science est meilleure que l\'argent',
      'ar': 'الْعِلْمُ خَيْرٌ مِنَ الْمَالِ',
      'fr': 'La science est meilleure que l\'argent. La science te protège, alors que c\'est toi qui protèges l\'argent.',
      'source': 'Parole de Ali - rapportée par Ibn Abdel Barr',
    },
    {
      'calife': 'Abou Bakr As-Siddiq',
      'titre': 'Restez fermes sur la vérité',
      'ar': 'الصِّدْقُ أَمَانَةٌ وَالْكَذِبُ خِيَانَةٌ',
      'fr': 'La véracité est un dépôt, et le mensonge est une trahison.',
      'source': 'Parole d\'Abou Bakr - Histoire des Califes',
    },
    {
      'calife': 'Omar ibn Al-Khattab',
      'titre': 'Juge-toi toi-même',
      'ar': 'حَاسِبُوا أَنْفُسَكُمْ قَبْلَ أَنْ تُحَاسَبُوا',
      'fr': 'Jugez-vous vous-mêmes avant d\'être jugés, et pesez vos actes avant qu\'ils soient pesés.',
      'source': 'Parole d\'Omar - Tirmidhi',
    },
    {
      'calife': 'Othman ibn Affan',
      'titre': 'La pudeur est de la foi',
      'ar': 'الْحَيَاءُ مِنَ الْإِيمَانِ',
      'fr': 'La pudeur fait partie de la foi. Othman était connu pour sa grande pudeur.',
      'source': 'Bukhari - Muslim',
    },
    {
      'calife': 'Ali ibn Abi Talib',
      'titre': 'Le silence est une sagesse',
      'ar': 'إِذَا تَمَّ الْعَقْلُ نَقَصَ الْكَلَامُ',
      'fr': 'Quand l\'intelligence est complète, la parole diminue. Le sage parle peu.',
      'source': 'Parole de Ali - Nahj Al-Balagha',
    },
  ];
    @override
  Widget build(BuildContext context) {
    final filtres = ['Tous', 'Abou Bakr As-Siddiq', 'Omar ibn Al-Khattab', 'Othman ibn Affan', 'Ali ibn Abi Talib'];
    final liste = filtre == 'Tous' ? hadiths : hadiths.where((h) => h['calife'] == filtre).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Hadiths des 4 Califes'), backgroundColor: const Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              children: filtres.map((f) {
                final actif = f == filtre;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(label: Text(f == 'Tous' ? 'Tous' : f.split(' ')[0] + ' ' + f.split(' ')[1]), selected: actif, selectedColor: const Color(0xFF0B4D3A), labelStyle: TextStyle(color: actif ? Colors.white : Colors.black), onSelected: (_) => setState(() => filtre = f)),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: liste.length,
              itemBuilder: (context, i) {
                final h = liste[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                                            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(20)), child: Text(h['calife']!, style: const TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold, fontSize: 12))),
                      const SizedBox(height: 10),
                      Text(h['titre']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 10),
                      Text(h['ar']!, textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
                      const SizedBox(height: 10),
                      Text(h['fr']!, style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 8),
                      Text(h['source']!, style: const TextStyle(color: Colors.grey, fontSize: 11, fontStyle: FontStyle.italic)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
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
    try {
      LocationPermission p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      Position pos = await Geolocator.getCurrentPosition();
      double lat1 = pos.latitude * 3.14159 / 180;
      double lon1 = pos.longitude * 3.14159 / 180;
      double lat2 = 21.4225 * 3.14159 / 180;
      double lon2 = 39.8262 * 3.14159 / 180;
      double dLon = lon2 - lon1;
      double y = Math.sin(dLon);
      double x = Math.cos(lat1) * Math.tan(lat2) - Math.sin(lat1) * Math.cos(dLon);
      double brng = Math.atan2(y, x) * 180 / 3.14159;
      if (mounted) setState(() => qibla = (brng + 360) % 360);
    } catch (e) {
      if (mounted) setState(() => qibla = 66.0);
    }
    Compass.events?.listen((e) {
      if (mounted) setState(() => heading = e.heading);
    });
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
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: liste.length,
    class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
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
  Future<void> _loadHijri() async {
    try {
      final now = DateTime.now();
      final res = await http.get(Uri.parse('https://api.aladhan.com/v1/gToH/${now.day}-${now.month}-${now.year}')).timeout(const Duration(seconds: 5));
      if (res.statusCode == 200) {
        final d = jsonDecode(res.body)['data']['hijri'];
        if (mounted) setState(() => hijri = '${d['day']} ${d['month']['en']} ${d['year']} AH');
      }
    } catch (e) { if (mounted) setState(() => hijri = 'Connecte-toi une fois pour voir Hijri'); }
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

class PrayerTimesPage extends StatelessWidget {
  const PrayerTimesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final prieres = {'Fajr':'05:15','Lever':'06:35','Dhuhr':'12:30','Asr':'15:45','Maghrib':'18:35','Isha':'19:50'};
    return Scaffold(appBar: AppBar(title: const Text('Horaires de Prière'), backgroundColor: AppTheme.green, foregroundColor: Colors.white), body: ListView(children: prieres.entries.map((e) => ListTile(leading: const Icon(Icons.mosque, color: Color(0xFF0B4D3A)), title: Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold)), trailing: Text(e.value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))).toList()));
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
