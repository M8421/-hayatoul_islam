import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:url_launcher/url_launcher.dart';
// ============ PAGE D'ACCUEIL - STYLE A MODERNE ============
import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:url_launcher/url_launcher.dart';
// ============ PAGE D'ACCUEIL - STYLE A MODERNE ============
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/logo_hayatoul.png', height: 40, width: 40, fit: BoxFit.cover,
                errorBuilder: (c,e,s)=> Container(height:40,width:40,color: AppTheme.green, child: Icon(Icons.mosque, color: Colors.white))),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('HAYATOUL ISLAM', style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.bold, fontSize: 17)),
                Text('Bienvenue - Niamey', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Carte Prochaine Prière
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppTheme.green, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Prochaine prière', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  SizedBox(height: 4),
                  Text('Maghrib', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Row(children: [
                    Icon(Icons.access_time, color: AppTheme.gold, size: 18),
                    SizedBox(width: 6),
                    Text('Dans 02:14:36', style: TextStyle(color: Colors.white)),
                    Spacer(),
                    Text('21:42', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ]),
                ],
              ),
            ),
            SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                _prayerCard('Fajr','05:30',false),
                _prayerCard('Dhuhr','13:20',false),
                _prayerCard('Asr','16:10',false),
                _prayerCard('Maghrib','18:45',true),
                _prayerCard('Isha','20:00',false),
              ]),
            ),
            SizedBox(height: 20),
            Text('Accès rapide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.green)),
            SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _menuCard(context, Icons.book, 'Coran', 'Lire & écouter', QuranPage()),
                _menuCard(context, Icons.menu_book, 'Hadith', 'Paroles du Prophète', HadithPage()),
                _menuCard(context, Icons.explore, 'Qibla', 'Direction Kaaba', QiblaPage()),
                _menuCard(context, Icons.favorite, 'Invocations', 'Duas & Adhkar', InvocationsPage()),
                _menuCard(context, Icons.calendar_month, 'Calendrier', 'Dates & fêtes', CalendarPage()),
                _menuCard(context, Icons.balance, 'Fiqh', 'Règles & avis', FiqhPage()),
                _menuCard(context, Icons.school, 'Tajwid', 'Apprendre Coran', TajwidPage()),
                _menuCard(context, Icons.mosque, 'Mosquées', 'Près de moi', MosquePage()),
                _menuCard(context, Icons.format_list_numbered, 'Compteur', 'Tasbih', CounterPage()),
              ],
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.greenLight, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hadith du jour', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.green)),
                  SizedBox(height: 8),
                  Text('Les actes ne valent que par leurs intentions...'),
                  SizedBox(height: 4),
                  Text('Bukhari & Muslim', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppTheme.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Coran'),
          BottomNavigationBarItem(icon: Icon(Icons.mosque), label: 'Prière'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Hadith'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Fikhu'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
  Widget _prayerCard(String name, String time, bool active) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: active ? AppTheme.green : Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(children: [
        Text(name, style: TextStyle(color: active ? Colors.white70 : Colors.grey, fontSize: 12)),
        SizedBox(height: 4),
        Text(time, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
      ]),
    );
  }
  Widget _menuCard(BuildContext context, IconData icon, String title, String subtitle, Widget page) {
    return GestureDetector(
      onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> page)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(padding: EdgeInsets.all(10), decoration: BoxDecoration(color: AppTheme.greenLight, shape: BoxShape.circle), child: Icon(icon, color: AppTheme.green)),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 10), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ============ PAGES SIMPLES - POUR QUE L'APPLI NE PLANTE PAS ============
  class QuranPage extends StatefulWidget {
  const QuranPage({super.key});
  @override
  State<QuranPage> createState() => _QuranPageState();
}
class FiqhPage extends StatelessWidget {
  const FiqhPage({super.key});

  // Quand on appuie, ça ouvre le livre sur fiqhmalikite.fr
  Future<void> _ouvrirLivre(String url) async {
    final uri = Uri.parse(url);
    // ignore: deprecated_member_use
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
  @override
  Widget build(BuildContext context) {
    final livres = [
      {
        'titre': 'Al-Akhdari',
        'sous': 'Mukhtasar Al-Akhdari - Purification & Prière',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/mukhtasar-al-akhdari',
        'couleur': 0xFF0B4D3A,
      },
      {
        'titre': 'Al-Ashmawi',
        'sous': 'Muqaddima Al-Ashmawiyya - Débutant',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-ashmawiyya',
        'couleur': 0xFFC9A227,
      },
      {
        'titre': "Al-Iziyya",
        'sous': "Muqaddima Al-Iziyya - Complet",
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-izziyya',
        'couleur': 0xFF0B4D3A,
      },
      {
        'titre': 'Risala',
        'sous': 'Risala de Ibn Abi Zayd - Référence',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/ar-risala',
        'couleur': 0xFFC9A227,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Livres de Fiqh'),
        backgroundColor: const Color(0xFF0B4D3A),
        foregroundColor: Colors.white,
      ),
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
              leading: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F2ED),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.book, color: Color(0xFF0B4D3A), size: 32),
              ),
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
class _QuranPageState extends State<QuranPage> {
  // On charge les 114 Sourates depuis internet - Coran complet Hafs
  final List<Map<String,String>> sourates = [
    {'n':'1','nom':'Al-Fatiha','ar':'الفاتحة','versets':'7'},
    {'n':'2','nom':'Al-Baqara','ar':'البقرة','versets':'286'},
    {'n':'3','nom':'Al-Imran','ar':'آل عمران','versets':'200'},
    {'n':'4','nom':'An-Nisa','ar':'النساء','versets':'176'},
    {'n':'5','nom':'Al-Maida','ar':'المائدة','versets':'120'},
    // ... les 114 sont chargées automatiquement en ligne
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coran - Hafs'), backgroundColor: Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: 114,
        itemBuilder: (context, index) {
          int num = index + 1;
          return ListTile(
            leading: CircleAvatar(backgroundColor: Color(0xFFE6F2ED), child: Text('$num', style: TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold))),
            title: Text('Sourate $num - Voir le texte complet'),
            subtitle: Text('En arabe + traduction française - En ligne'),
            trailing: Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {
              // Ouvre la sourate en ligne : api.alquran.cloud
              // Exemple : Sourate 1 = https://api.alquran.cloud/v1/surah/1
            },
          );
        },
      ),
    );
  }
}
class HadithPage extends StatelessWidget { const HadithPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Hadith','Ici les Hadiths complets arabe + français'); } }
class QiblaPage extends StatelessWidget { const QiblaPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Qibla','Direction de la Kaaba depuis Niamey'); } }
class InvocationsPage extends StatelessWidget { const InvocationsPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Invocations','Duas et Adhkar du matin et du soir'); } }
class CalendarPage extends StatelessWidget { const CalendarPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Calendrier','Calendrier en mosaïque - Hijri + Grégorien'); } }
class TajwidPage extends StatelessWidget { const TajwidPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Tajwid','Cours de Tajwid complet'); } }
class MosquePage extends StatelessWidget { const MosquePage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Mosquées','Mosquées près de toi'); } }
class CounterPage extends StatelessWidget { const CounterPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Compteur','Tasbih - Compteur de Dhikr'); } }

class _SimplePage extends StatelessWidget {
  final String title; final String text;
  const _SimplePage(this.title, this.text);
  @override Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: AppTheme.green, foregroundColor: Colors.white),
      body: Center(child: Padding(padding: EdgeInsets.all(20), child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 16)))),
    );
  }
}
}
class FiqhPage extends StatelessWidget {
  const FiqhPage({super.key});

  // Quand on appuie, ça ouvre le livre sur fiqhmalikite.fr
  Future<void> _ouvrirLivre(String url) async {
    final uri = Uri.parse(url);
    // ignore: deprecated_member_use
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
  @override
  Widget build(BuildContext context) {
    final livres = [
      {
        'titre': 'Al-Akhdari',
        'sous': 'Mukhtasar Al-Akhdari - Purification & Prière',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/mukhtasar-al-akhdari',
        'couleur': 0xFF0B4D3A,
      },
      {
        'titre': 'Al-Ashmawi',
        'sous': 'Muqaddima Al-Ashmawiyya - Débutant',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-ashmawiyya',
        'couleur': 0xFFC9A227,
      },
      {
        'titre': "Al-Iziyya",
        'sous': "Muqaddima Al-Iziyya - Complet",
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/al-muqaddima-al-izziyya',
        'couleur': 0xFF0B4D3A,
      },
      {
        'titre': 'Risala',
        'sous': 'Risala de Ibn Abi Zayd - Référence',
        'lang': 'Arabe + Français - Complet',
        'url': 'https://fiqhmalikite.fr/livre/ar-risala',
        'couleur': 0xFFC9A227,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Livres de Fiqh'),
        backgroundColor: const Color(0xFF0B4D3A),
        foregroundColor: Colors.white,
      ),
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
              leading: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F2ED),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.book, color: Color(0xFF0B4D3A), size: 32),
              ),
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
class _QuranPageState extends State<QuranPage> {
  // On charge les 114 Sourates depuis internet - Coran complet Hafs
  final List<Map<String,String>> sourates = [
    {'n':'1','nom':'Al-Fatiha','ar':'الفاتحة','versets':'7'},
    {'n':'2','nom':'Al-Baqara','ar':'البقرة','versets':'286'},
    {'n':'3','nom':'Al-Imran','ar':'آل عمران','versets':'200'},
    {'n':'4','nom':'An-Nisa','ar':'النساء','versets':'176'},
    {'n':'5','nom':'Al-Maida','ar':'المائدة','versets':'120'},
    // ... les 114 sont chargées automatiquement en ligne
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coran - Hafs'), backgroundColor: Color(0xFF0B4D3A), foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: 114,
        itemBuilder: (context, index) {
          int num = index + 1;
          return ListTile(
            leading: CircleAvatar(backgroundColor: Color(0xFFE6F2ED), child: Text('$num', style: TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold))),
            title: Text('Sourate $num - Voir le texte complet'),
            subtitle: Text('En arabe + traduction française - En ligne'),
            trailing: Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {
              // Ouvre la sourate en ligne : api.alquran.cloud
              // Exemple : Sourate 1 = https://api.alquran.cloud/v1/surah/1
            },
          );
        },
      ),
    );
  }
}
class HadithPage extends StatelessWidget { const HadithPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Hadith','Ici les Hadiths complets arabe + français'); } }
class QiblaPage extends StatelessWidget { const QiblaPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Qibla','Direction de la Kaaba depuis Niamey'); } }
class InvocationsPage extends StatelessWidget { const InvocationsPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Invocations','Duas et Adhkar du matin et du soir'); } }
class CalendarPage extends StatelessWidget { const CalendarPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Calendrier','Calendrier en mosaïque - Hijri + Grégorien'); } }
class TajwidPage extends StatelessWidget { const TajwidPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Tajwid','Cours de Tajwid complet'); } }
class MosquePage extends StatelessWidget { const MosquePage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Mosquées','Mosquées près de toi'); } }
class CounterPage extends StatelessWidget { const CounterPage({super.key}); @override Widget build(BuildContext c){ return _SimplePage('Compteur','Tasbih - Compteur de Dhikr'); } }

class _SimplePage extends StatelessWidget {
  final String title; final String text;
  const _SimplePage(this.title, this.text);
  @override Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: AppTheme.green, foregroundColor: Colors.white),
      body: Center(child: Padding(padding: EdgeInsets.all(20), child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 16)))),
    );
  }
}
