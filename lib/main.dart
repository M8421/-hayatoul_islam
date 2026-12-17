import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'dart:math' as math;
import 'package:share_plus/share_plus.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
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
  Map<String, bool> azanOn = {'Fajr': true, 'Dhuhr': true, 'Asr': true, 'Maghrib': true, 'Isha': true};
  int minutesAvantHadith = 15;
  String choixAzan = 'Azan de la Mecque';

  // --- VILLE MODIFIABLE ---
  String villeChoisie = 'Ayorou';
  final Map<String, List<double>> villes = {
    'Ayorou': [14.73, 0.91],
    'Niamey': [13.51, 2.11],
    'Tillaberi': [14.21, 1.45],
    'Dosso': [13.05, 3.19],
    'Maradi': [13.50, 7.10],
    'Zinder': [13.80, 8.98],
    'Tahoua': [14.89, 5.26],
    'Agadez': [16.97, 7.99],
    'Diffa': [13.31, 12.61],
  };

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

  // --- COURS QUI S'OUVRENT ---
  Widget _buildCours() {
    final cours = [
      {'t': 'La Prière', 'd': 'Comment prier correctement, étape par étape', 'c': '1. Fais tes ablutions\n2. Mets-toi face à la Qibla\n3. Dis Allahou Akbar (Takbir)\n4. Lis Al-Fatiha puis une sourate\n5. Incline-toi (Roukou) : Subhana Rabbiyal Adhim 3 fois\n6. Relève-toi : Sami Allahou Liman Hamidah\n7. Prosterne-toi (Soudjoud) : Subhana Rabbiyal Aala 3 fois\n8. Assieds-toi, puis 2ème prosternation\n9. Pour 2 rakats, fais le Tachahoud\n10. Salam à droite puis à gauche.\n\nAstuce : Prie lentement, ne te presse pas.'},
      {'t': 'Les Ablutions', 'd': 'Wudhu complet, avec les erreurs à éviter', 'c': '1. Dis Bismillah, lave tes mains 3 fois\n2. Rince ta bouche 3 fois\n3. Nettoie ton nez 3 fois\n4. Lave ton visage 3 fois\n5. Lave ton bras droit jusqu\'au coude 3 fois, puis gauche\n6. Passe ta main mouillée sur ta tête\n7. Nettoie tes oreilles\n8. Lave ton pied droit jusqu\'à la cheville 3 fois, puis gauche\n\nErreur à éviter : ne pas oublier entre les doigts et les talons.'},
      {'t': 'Le Ghusl - Le Bain de Purification', 'd': 'Après l\'état de grande impureté, en toute pudeur', 'c': '1. Intention dans le coeur\n2. Lave tes mains et tes parties intimes\n3. Fais tes ablutions comme pour la prière\n4. Verse l\'eau sur ta tête 3 fois\n5. Verse l\'eau sur tout ton corps, côté droit puis gauche\n6. Assure-toi que l\'eau touche partout, même sous les cheveux.\n\nGhusl obligatoire après le rapport, après les règles, après l\'accouchement.'},
      {'t': 'La Purification de la Femme', 'd': 'Après les règles et après l\'accouchement, avec respect', 'c': 'Après les règles (Hayd) ou les lochies (Nifas), quand le sang s\'arrête complètement :\n1. Fais le Ghusl complet\n2. Tu peux ensuite prier et jeûner\n3. Pendant les règles, pas de prière, pas de jeûne, pas de toucher le Coran.\n\nC\'est une facilité d\'Allah, pas une punition.'},
      {'t': 'La Prière du Défunt', 'd': 'Janaza, pas à pas', 'c': 'La prière Janaza se fait debout, sans Roukou ni Soudjoud :\n1er Takbir : Lis Al-Fatiha\n2ème Takbir : Prie sur le Prophète (Salat Ibrahimiya)\n3ème Takbir : Fais des Douas pour le défunt\n4ème Takbir : Salam\n\nC\'est un droit du musulman sur son frère.'},
      {'t': 'La Prière des 2 Aïd', 'd': 'Aïd Al-Fitr et Aïd Al-Adha', 'c': '1. Fais le Ghusl, mets tes beaux habits\n2. Va au lieu de prière\n3. 1ère Rakat : 7 Takbirs + Al-Fatiha + sourate\n4. 2ème Rakat : 5 Takbirs + Al-Fatiha + sourate\n5. Écoute le Khoutba (sermon)\n\nAïd Al-Fitr : après Ramadan. Aïd Al-Adha : jour du sacrifice.'},
      {'t': 'Le Tayammum', 'd': 'Quand il n\'y a pas d\'eau', 'c': 'Quand il n\'y a pas d\'eau ou tu es malade :\n1. Intention\n2. Frappe tes deux mains sur la terre propre\n3. Passe-les sur ton visage\n4. Frappe encore, passe sur tes bras jusqu\'au coude\n\nLe Tayammum remplace les ablutions et le Ghusl. Dès que tu trouves l\'eau, tu refais avec l\'eau.'},
      {'t': 'Le Jeûne de Ramadan', 'd': 'Les règles, les erreurs, la nuit du Destin', 'c': 'Tu ne manges pas, tu ne bois pas, du Fajr au Maghrib.\n\nCe qui annule : manger, boire volontairement, rapport.\nCe qui n\'annule pas : oublier et manger par oubli, se brosser les dents.\n\nLa Nuit du Destin (Laylatoul Qadr) : cherche-la dans les 10 dernières nuits, surtout les nuits impaires. Dis : Allahoumma Innaka Afouwwoun Touhibboul Afwa Fa\'fou Anni.'},
      {'t': 'Les 4 Mois Sacrés', 'd': 'Muharram, Rajab, Dhul-Qa\'da, Dhul-Hijja', 'c': 'Muharram : 1er mois, jeûne de Achoura le 10.\nRajab : mois sacré, prépare Ramadan.\nDhul-Qa\'da : mois sacré avant le Hajj.\nDhul-Hijja : mois du Hajj et de Aïd Al-Adha, les 10 premiers jours sont les meilleurs jours de l\'année.\n\nDans ces mois, évite encore plus les péchés, multiplie les bonnes actions.'},
      {'t': 'Arabe + Français', 'd': '1er cours : Arabe et Français en même temps', 'c': 'Apprenons ensemble :\n\nBismillah = Au nom d\'Allah\nAlhamdoulillah = Louange à Allah\nAssalamou Aleykoum = Que la paix soit sur vous\nIncha Allah = Si Allah veut\nMacha Allah = Ce qu\'Allah a voulu\n\nRépète chaque mot 3 fois par jour. C\'est comme ça qu\'on apprend.'},
    ];
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Cours', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...cours.map((c) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
        leading: const Icon(Icons.school, color: Colors.green),
        title: Text(c['t']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(c['d']!),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CoursDetailPage(titre: c['t']!, contenu: c['c']!))),
      ))),
    ]);
  }

  // --- PRIERES MODIFIABLES PAR VILLE ---
  Widget _buildPrieres() {
    final coord = villes[villeChoisie]!;
    final coords = Coordinates(coord[0], coord[1]);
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
    int jour = DateTime.now().weekday;
    Hadith hadithDuJour = hadiths[(jour - 1) * 5];
    return ListView(padding: const EdgeInsets.all(16), children: [
      Text('Heures de Prières - $villeChoisie', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const Text('Calcul hors-ligne, sans internet', style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 12),
      Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.green)),
        child: Row(children: [const Icon(Icons.location_on, color: Colors.green), const SizedBox(width: 8), const Text('Ta ville : ', style: TextStyle(fontWeight: FontWeight.bold)), Expanded(child: DropdownButton<String>(value: villeChoisie, isExpanded: true, underline: const SizedBox(), items: villes.keys.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) => setState(() => villeChoisie = v!)))])),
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

  Widget _buildChat() {
    return const ChatPage();
  }
}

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

// PAGE DETAIL COURS
class CoursDetailPage extends StatelessWidget {
  final String titre; final String contenu;
  const CoursDetailPage({super.key, required this.titre, required this.contenu});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titre), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20),
        child: Text(contenu, style: const TextStyle(fontSize: 16, height: 1.7))),
    );
  }
}

// BOUSSOLE QIBLA
class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});
  @override
  State<QiblaPage> createState() => _QiblaPageState();
}
class _QiblaPageState extends State<QiblaPage> {
  double _qiblaBearing = 0;
  @override
  void initState() { super.initState(); _getQibla(); }
  Future<void> _getQibla() async {
    double lat = 13.5126; double lng = 2.1125;
    try {
      bool service = await Geolocator.isLocationServiceEnabled();
      if (service) {
        LocationPermission perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) { perm = await Geolocator.requestPermission(); }
        if (perm != LocationPermission.denied && perm != LocationPermission.deniedForever) {
          Position pos = await Geolocator.getCurrentPosition(); lat = pos.latitude; lng = pos.longitude;
        }
      }
    } catch (_) {}
    double kaabaLat = 21.422487 * math.pi / 180;
    double kaabaLng = 39.826206 * math.pi / 180;
    double userLat = lat * math.pi / 180;
    double userLng = lng * math.pi / 180;
    double dLng = kaabaLng - userLng;
    double y = math.sin(dLng);
    double x = math.cos(userLat) * math.tan(kaabaLat) - math.sin(userLat) * math.cos(dLng);
    double bearing = math.atan2(y, x) * 180 / math.pi;
    setState(() { _qiblaBearing = (bearing + 360) % 360; });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Boussole Qibla'), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('Direction Qibla : ${_qiblaBearing.toStringAsFixed(0)}°', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        StreamBuilder<CompassEvent>(stream: FlutterCompass.events, builder: (context, snapshot) {
          if (!snapshot.hasData) { return const CircularProgressIndicator(); }
          double heading = snapshot.data!.heading ?? 0;
          double angle = (_qiblaBearing - heading) * math.pi / 180;
          return Transform.rotate(angle: angle, child: const Icon(Icons.navigation, size: 180, color: Colors.green));
        }),
        const SizedBox(height: 20),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text('Tournez le téléphone jusqu’à ce que la flèche soit en haut', textAlign: TextAlign.center)),
      ])),
    );
  }
}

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
      Container(padding: const EdgeInsets.all(12), color: Colors.green[50], child: Row(children: [const Icon(Icons.info, color: Colors.green), const SizedBox(width: 8), Expanded(child: Text('Chat ouvert à tous. Tu es : $pseudo - Reste dans l\'ombre, pas de contact privé.',
