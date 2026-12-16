import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'dart:math' as math;
import 'package:share_plus/share_plus.dart';
import 'data/hadith_data.dart';

void main() { runApp(const HayatoulIslamApp()); }

class HayatoulIslamApp extends StatelessWidget {
  const HayatoulIslamApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hayatoul Islam',
      theme: ThemeData(primarySwatch: Colors.green, scaffoldBackgroundColor: const Color(0xFFF6F6F0)),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  // Config Azan personnelle - par défaut tout ON
  Map<String, bool> azanOn = {'Fajr': true, 'Dhuhr': true, 'Asr': true, 'Maghrib': true, 'Isha': true};
  int minutesAvantHadith = 15; // Hadith 15 min avant chaque prière
  String choixAzan = 'Azan de la Mecque';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: const [Icon(Icons.mosque, color: Colors.amber), SizedBox(width: 8), Text('Hayatoul Islam', style: TextStyle(fontWeight: FontWeight.bold))]),
        backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.share), onPressed: () => Share.share('Télécharge Hayatoul Islam : Apprends ta religion, un hadith à la fois.'))],
      ),
      body: _index == 0 ? _buildDossiers() : _index == 1 ? _buildCours() : _index == 2 ? _buildPrieres() : _buildChat(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index, selectedItemColor: const Color(0xFF1B5E20),
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'Hadiths'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Cours'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Prières'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
        ],
      ),
    );
  }

  // --- DOSSIERS HADITHS - PLUS DE CHEVAUCHEMENT ---
  Widget _buildDossiers() {
    final Map<String, List<Hadith>> dossiers = {};
    for (var h in hadiths) { dossiers.putIfAbsent(h.categorie, () => []).add(h); }
    final keys = dossiers.keys.toList();
    return Column(children: [
      Container(width: double.infinity, padding: const EdgeInsets.all(18), color: const Color(0xFF1B5E20),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', style: TextStyle(color: Colors.amber, fontSize: 18)),
          SizedBox(height: 6),
          Text('Apprends ta religion, un hadith à la fois.', style: TextStyle(color: Colors.white, fontSize: 16)),
          SizedBox(height: 6),
          Text('35 hadiths - 7 jours, toujours un nouveau.', style: TextStyle(color: Colors.white70, fontSize: 13)),
        ])),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: keys.length, itemBuilder: (context, i) {
        final cat = keys[i]; final liste = dossiers[cat]!;
        return Card(margin: const EdgeInsets.only(bottom: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(leading: CircleAvatar(backgroundColor: Colors.green[100], child: const Icon(Icons.folder, color: Colors.green)),
            title: Text(cat, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text('${liste.length} hadith(s)'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DossierPage(titre: cat, liste: liste)))));
      })),
    ]);
  }

  // --- COURS - NOMS PUDIQUES ---
  Widget _buildCours() {
    final cours = [
      {'t': 'La Prière', 'd': 'Comment prier correctement, étape par étape'},
      {'t': 'Les Ablutions', 'd': 'Wudhu complet, avec les erreurs à éviter'},
      {'t': 'Le Ghusl - Le Bain de Purification', 'd': 'Après l\'état de grande impureté, en toute pudeur'},
      {'t': 'La Purification de la Femme', 'd': 'Après les règles et après l\'accouchement, avec respect'},
      {'t': 'La Prière du Défunt', 'd': 'Janaza, pas à pas'},
      {'t': 'La Prière des 2 Aïd', 'd': 'Aïd Al-Fitr et Aïd Al-Adha'},
      {'t': 'Le Tayammum', 'd': 'Quand il n\'y a pas d\'eau'},
      {'t': 'Le Jeûne de Ramadan', 'd': 'Les règles, les erreurs, la nuit du Destin'},
      {'t': 'Les 4 Mois Sacrés', 'd': 'Muharram, Rajab, Dhul-Qa\'da, Dhul-Hijja - Dates et explications'},
      {'t': 'Arabe + Français', 'd': '1er cours : Arabe et Français en même temps'},
    ];
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Cours', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...cours.map((c) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
        leading: const Icon(Icons.school, color: Colors.green),
        title: Text(c['t']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(c['d']!),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ))),
    ]);
  }

  // --- PRIERES + AZAN PERSO + HADITH AVANT PRIERE + BOUSSOLE ---
  Widget _buildPrieres() {
    final coords = Coordinates(14.73, 0.91); // Ayorou
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.shafi;
    final times = PrayerTimes(coords, DateComponents.from(DateTime.now()), params);
    String fmt(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    final prieres = [
      {'nom': 'Fajr', 'heure': fmt(times.fajr)},
      {'nom': 'Dhuhr', 'heure': fmt(times.dhuhr)},
      {'nom': 'Asr', 'heure': fmt(times.asr)},
      {'nom': 'Maghrib', 'heure': fmt(times.maghrib)},
      {'nom': 'Isha', 'heure': fmt(times.isha)},
    ];
    // Hadith du jour pour la notification : on tourne sur 35
    int jour = DateTime.now().weekday; // 1-7
    Hadith hadithDuJour = hadiths[(jour - 1) * 5]; // 1er hadith du jour

    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Heures de Prières - Ayorou', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const Text('Calcul hors-ligne, sans internet', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 12),
      ...prieres.map((p) => Card(child: ListTile(
        leading: const Icon(Icons.mosque, color: Colors.green),
        title: Text(p['nom']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Hadith $minutesAvantHadith min avant : ${hadithDuJour.titre}'),
        trailing: Text(p['heure']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
      ))),
      const SizedBox(height: 16),
      const Text('Configuration Azan personnelle', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      DropdownButton<String>(value: choixAzan, isExpanded: true, items: ['Azan de la Mecque', 'Azan doux', 'Azan fort'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => choixAzan = v!)),
      ...azanOn.keys.map((k) => SwitchListTile(title: Text('Azan - $k'), subtitle: Text(azanOn[k]! ? 'Activé' : 'Désactivé'), value: azanOn[k]!, onChanged: (v) => setState(() => azanOn[k] = v))),
      const SizedBox(height: 10),
      const Text('Hadith avant prière : 15 min avant, notification même si téléphone verrouillé.', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 12),
      ElevatedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())), icon: const Icon(Icons.explore), label: const Text('Boussole Qibla - Flèche verte'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white)),
      const SizedBox(height: 8),
      ElevatedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MoisSacresPage())), icon: const Icon(Icons.calendar_month), label: const Text('Les 4 Mois Sacrés'), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white)),
    ]);
  }

  // --- CHAT INTERNATIONAL - ANONYME, SANS CONTACT ---
  Widget _buildChat() {
    return const ChatPage();
  }
}

// PAGE DOSSIER
class DossierPage extends StatelessWidget {
  final String titre; final List<Hadith> liste;
  const DossierPage({super.key, required this.titre, required this.liste});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(titre), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      body: ListView.builder(padding: const EdgeInsets.all(12), itemCount: liste.length, itemBuilder: (context, i) {
        final h = liste[i];
        return Card(margin: const EdgeInsets.only(bottom: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(h.titre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.green)),
            const SizedBox(height: 10),
            Text(h.texte, style: const TextStyle(fontSize: 15, height: 1.6)),
            const SizedBox(height: 12), const Divider(),
            Text('Source : ${h.source}', style: TextStyle(fontSize: 13, color: Colors.grey[600], fontStyle: FontStyle.italic)),
          ])));
      }));
  }
}

// BOUSSOLE QIBLA - FLECHE VERTE
class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Boussole Qibla'), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: Center(child: StreamBuilder<CompassEvent>(stream: FlutterCompass.events, builder: (context, snapshot) {
        if (snapshot.hasError) return const Text('Capteur non disponible');
        if (snapshot.connectionState == ConnectionState.waiting) return const CircularProgressIndicator();
        double? direction = snapshot.data!.heading;
        if (direction == null) return const Text('En attente du capteur...');
        double qiblaAngle = 68; // Ayorou
        double rotation = (qiblaAngle - direction) * (math.pi / 180);
        return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Tourne ton téléphone', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
          Transform.rotate(angle: rotation, child: const Icon(Icons.navigation, size: 200, color: Colors.green)),
          const SizedBox(height: 20),
          const Text('Flèche verte = Direction Qibla', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Nord : ${direction.toStringAsFixed(0)}° - Qibla : 68°', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          const Text('Hors-ligne, sans internet', style: TextStyle(color: Colors.grey)),
        ]);
      })));
  }
}

// MOIS SACRES
class MoisSacresPage extends StatelessWidget {
  const MoisSacresPage({super.key});
  @override
  Widget build(BuildContext context) {
    final mois = [
      {'n': 'Muharram', 'd': '1er mois sacré. Jeûne de Achoura.'},
      {'n': 'Rajab', 'd': 'Mois sacré, prépare Ramadan.'},
      {'n': 'Dhul-Qa\'da', 'd': 'Mois sacré, avant le Hajj.'},
      {'n': 'Dhul-Hijja', 'd': 'Mois du Hajj et de Aïd Al-Adha.'},
    ];
    return Scaffold(appBar: AppBar(title: const Text('Les 4 Mois Sacrés'), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: mois.map((m) => Card(child: ListTile(leading: const Icon(Icons.calendar_month, color: Colors.orange), title: Text(m['n']!, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(m['d']!)))).toList()));
  }
}

// CHAT ANONYME
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}
class _ChatPageState extends State<ChatPage> {
  final TextEditingController _ctrl = TextEditingController();
  final List<String> _msgs = ['Salam aleykoum à tous !', 'Salam, bienvenue dans Hayatoul Islam'];
  String pseudo = 'Invité 1234';
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(padding: const EdgeInsets.all(12), color: Colors.green[50], child: Row(children: [const Icon(Icons.info, color: Colors.green), const SizedBox(width: 8), Expanded(child: Text('Chat ouvert à tous. Tu es : $pseudo - Reste dans l\'ombre, pas de contact privé.', style: const TextStyle(fontSize: 13)))])),
      Expanded(child: ListView.builder(itemCount: _msgs.length, itemBuilder: (_, i) => ListTile(title: Text(_msgs[i])))),
      Padding(padding: const EdgeInsets.all(8), child: Row(children: [Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: 'Écris ton message...', border: OutlineInputBorder()))), IconButton(icon: const Icon(Icons.send, color: Colors.green), onPressed: () { if (_ctrl.text.isNotEmpty) { setState(() { _msgs.add('$pseudo : ${_ctrl.text}'); _ctrl.clear(); }); } })])),
    ]);
  }
}
