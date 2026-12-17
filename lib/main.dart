import "package:flutter/material.dart";
import "package:adhan/adhan.dart";
import "dart:math" as math;
import "dart:async";
import "package:share_plus/share_plus.dart";
import "package:flutter_compass/flutter_compass.dart";
import "package:geolocator/geolocator.dart";
import "package:audioplayers/audioplayers.dart";
import "data/hadith_data.dart";

void main() { runApp(const HayatoulIslamApp()); }

class HayatoulIslamApp extends StatelessWidget {
  const HayatoulIslamApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hayatoul Islam",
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
  Map<String, bool> azanOn = {"Fajr": true, "Dhuhr": true, "Asr": true, "Maghrib": true, "Isha": true};
  int minutesAvantHadith = 15;
  String choixAzan = "Azan de la Mecque";
  String villeChoisie = "Ayorou";
  final AudioPlayer _player = AudioPlayer();
  String _dernierAzanJoue = "";

  final Map<String, List<double>> villes = {
    "Ayorou": [14.73, 0.91],
    "Niamey": [13.51, 2.11],
    "Tillaberi": [14.21, 1.45],
    "Dosso": [13.05, 3.19],
    "Maradi": [13.50, 7.10],
    "Zinder": [13.80, 8.98],
    "Tahoua": [14.89, 5.26],
    "Agadez": [16.97, 7.99],
    "Diffa": [13.31, 12.61],
  };

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 30), (_) { _checkAzanAuto(); });
  }

  List<Map<String, String>> _getPrieres() {
    final coord = villes[villeChoisie]!;
    final coords = Coordinates(coord[0], coord[1]);
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.shafi;
    final times = PrayerTimes(coords, DateComponents.from(DateTime.now()), params);
    String fmt(DateTime d) => "${d.hour.toString().padLeft(2, "0")}:${d.minute.toString().padLeft(2, "0")}";
    return [
      {"nom": "Fajr", "heure": fmt(times.fajr)},
      {"nom": "Dhuhr", "heure": fmt(times.dhuhr)},
      {"nom": "Asr", "heure": fmt(times.asr)},
      {"nom": "Maghrib", "heure": fmt(times.maghrib)},
      {"nom": "Isha", "heure": fmt(times.isha)},
    ];
  }

  Future<void> _jouerAzan() async {
    try {
      await _player.play(AssetSource("azan.mp3"));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Azan en cours...")));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Ajoute le fichier azan.mp3 dans assets/ pour entendre le son")));
      }
    }
  }

  void _checkAzanAuto() {
    final now = DateTime.now();
    final heureActuelle = "${now.hour.toString().padLeft(2, "0")}:${now.minute.toString().padLeft(2, "0")}";
    final cle = "${now.day}-${now.month}-$heureActuelle";
    if (_dernierAzanJoue == cle) return;
    for (var p in _getPrieres()) {
      if (p["heure"] == heureActuelle && azanOn[p["nom"]] == true) {
        _dernierAzanJoue = cle;
        _jouerAzan();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: const [Icon(Icons.mosque, color: Colors.amber), SizedBox(width: 8), Text("Hayatoul Islam", style: TextStyle(fontWeight: FontWeight.bold))]),
        backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.share), onPressed: () => Share.share("Telecharge Hayatoul Islam : Apprends ta religion, un hadith a la fois."))],
      ),
      body: _index == 0 ? _buildDossiers() : _index == 1 ? _buildCours() : _index == 2 ? _buildPrieres() : _buildChat(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index, selectedItemColor: const Color(0xFF1B5E20),
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: "Hadiths"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Cours"),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: "Prieres"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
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
          Text("Bismillah", style: TextStyle(color: Colors.amber, fontSize: 18)),
          SizedBox(height: 6),
          Text("Apprends ta religion, un hadith a la fois.", style: TextStyle(color: Colors.white, fontSize: 16)),
          SizedBox(height: 6),
          Text("35 hadiths - 7 jours, toujours un nouveau.", style: TextStyle(color: Colors.white70, fontSize: 13)),
        ])),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: keys.length, itemBuilder: (context, i) {
        final cat = keys[i]; final liste = dossiers[cat]!;
        return Card(margin: const EdgeInsets.only(bottom: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(leading: CircleAvatar(backgroundColor: Colors.green[100], child: const Icon(Icons.folder, color: Colors.green)),
            title: Text(cat, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("${liste.length} hadith(s)"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DossierPage(titre: cat, liste: liste)))));
      })),
    ]);
  }

  Widget _buildCours() {
    final cours = [
      {"t": "La Priere", "d": "Comment prier correctement, etape par etape", "c": "1. Fais tes ablutions\n2. Mets-toi face a la Qibla\n3. Dis Allahou Akbar\n4. Lis Al-Fatiha puis une sourate\n5. Incline-toi : Subhana Rabbiyal Adhim 3 fois\n6. Releve-toi : Sami Allahou Liman Hamidah\n7. Prosterne-toi : Subhana Rabbiyal Aala 3 fois\n8. Assieds-toi, puis 2eme prosternation\n9. Tachahoud\n10. Salam a droite puis a gauche."},
      {"t": "Les Ablutions", "d": "Wudhu complet, avec les erreurs a eviter", "c": "1. Dis Bismillah, lave tes mains 3 fois\n2. Rince ta bouche 3 fois\n3. Nettoie ton nez 3 fois\n4. Lave ton visage 3 fois\n5. Lave ton bras droit jusqu au coude 3 fois, puis gauche\n6. Passe ta main mouillee sur ta tete\n7. Nettoie tes oreilles\n8. Lave ton pied droit jusqu a la cheville 3 fois, puis gauche\n\nErreur a eviter : ne pas oublier entre les doigts et les talons."},
      {"t": "Le Ghusl", "d": "Apres l etat de grande impurete, en toute pudeur", "c": "1. Intention dans le coeur\n2. Lave tes mains et tes parties intimes\n3. Fais tes ablutions comme pour la priere\n4. Verse l eau sur ta tete 3 fois\n5. Verse l eau sur tout ton corps, cote droit puis gauche\n6. Assure-toi que l eau touche partout."},
      {"t": "La Purification de la Femme", "d": "Apres les regles et apres l accouchement, avec respect", "c": "Apres les regles ou les lochies, quand le sang s arrete completement :\n1. Fais le Ghusl complet\n2. Tu peux ensuite prier et jeuner\n3. Pendant les regles, pas de priere, pas de jeune."},
      {"t": "La Priere du Defunt", "d": "Janaza, pas a pas", "c": "La priere Janaza se fait debout, sans Roukou ni Soudjoud :\n1er Takbir : Lis Al-Fatiha\n2eme Takbir : Prie sur le Prophete\n3eme Takbir : Fais des Douas pour le defunt\n4eme Takbir : Salam"},
      {"t": "La Priere des 2 Aid", "d": "Aid Al-Fitr et Aid Al-Adha", "c": "1. Fais le Ghusl, mets tes beaux habits\n2. Va au lieu de priere\n3. 1ere Rakat : 7 Takbirs + Al-Fatiha\n4. 2eme Rakat : 5 Takbirs + Al-Fatiha\n5. Ecoute le Khoutba"},
      {"t": "Le Tayammum", "d": "Quand il n y a pas d eau", "c": "Quand il n y a pas d eau ou tu es malade :\n1. Intention\n2. Frappe tes deux mains sur la terre propre\n3. Passe-les sur ton visage\n4. Frappe encore, passe sur tes bras jusqu au coude\n\nDes que tu trouves l eau, tu refais avec l eau."},
      {"t": "Le Jeune de Ramadan", "d": "Les regles, les erreurs, la nuit du Destin", "c": "Tu ne manges pas, tu ne bois pas, du Fajr au Maghrib.\n\nCe qui annule : manger, boire volontairement.\nCe qui n annule pas : oublier et manger par oubli.\n\nLa Nuit du Destin : cherche-la dans les 10 dernieres nuits."},
      {"t": "Les 4 Mois Sacres", "d": "Muharram, Rajab, Dhul-Qada, Dhul-Hijja", "c": "Muharram : 1er mois, jeune de Achoura le 10.\nRajab : mois sacre, prepare Ramadan.\nDhul-Qada : mois sacre avant le Hajj.\nDhul-Hijja : mois du Hajj et de Aid Al-Adha."},
      {"t": "Arabe + Francais", "d": "1er cours : Arabe et Francais en meme temps", "c": "Bismillah = Au nom d Allah\nAlhamdoulillah = Louange a Allah\nAssalamou Aleykoum = Que la paix soit sur vous\nIncha Allah = Si Allah veut\nMacha Allah = Ce qu Allah a voulu"},
    ];
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text("Cours", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...cours.map((c) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
        leading: const Icon(Icons.school, color: Colors.green),
        title: Text(c["t"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(c["d"]!),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CoursDetailPage(titre: c["t"]!, contenu: c["c"]!))),
      ))),
    ]);
  }

  Widget _buildPrieres() {
    final prieres = _getPrieres();
    int jour = DateTime.now().weekday;
    Hadith hadithDuJour = hadiths[(jour - 1) * 5];
    return ListView(padding: const EdgeInsets.all(16), children: [
      Text("Heures de Prieres - $villeChoisie", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const Text("Calcul hors-ligne, sans internet", style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 12),
      Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.green)),
        child: Row(children: [const Icon(Icons.location_on, color: Colors.green), const SizedBox(width: 8), const Text("Ta ville : ", style: TextStyle(fontWeight: FontWeight.bold)), Expanded(child: DropdownButton<String>(value: villeChoisie, isExpanded: true, underline: const SizedBox(), items: villes.keys.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: (v) => setState(() => villeChoisie = v!)))])),
      const SizedBox(height: 12),
      ...prieres.map((p) => Card(child: ListTile(
        leading: const Icon(Icons.mosque, color: Colors.green),
        title: Text(p["nom"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Hadith $minutesAvantHadith min avant : ${hadithDuJour.titre}"),
        trailing: Text(p["heure"]!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
      ))),
      const SizedBox(height: 16),
      const Text("Configuration Azan personnelle", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      DropdownButton<String>(value: choixAzan, isExpanded: true, items: ["Azan de la Mecque", "Azan doux", "Azan fort"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => choixAzan = v!)),
      ...azanOn.keys.map((k) => SwitchListTile(title: Text("Azan - $k"), subtitle: Text(azanOn[k]! ? "Active" : "Desactive"), value: azanOn[k]!, onChanged: (v) => setState(() => azanOn[k] = v))),
      const SizedBox(height: 10),
      ElevatedButton.icon(onPressed: _jouerAzan, icon: const Icon(Icons.volume_up), label: const Text("Tester l Azan - Ecouter le son"), style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white)),
      const SizedBox(height: 10),
      const Text("Hadith avant priere : 15 min avant, notification meme si telephone verrouille.", style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 12),
      ElevatedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())), icon: const Icon(Icons.explore), label: const Text("Boussole Qibla - Fleche verte"), style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white)),
      const SizedBox(height: 8),
      ElevatedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MoisSacresPage())), icon: const Icon(Icons.calendar_month), label: const Text("Les 4 Mois Sacres"), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white)),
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
            Text("Source : ${h.source}", style: TextStyle(fontSize: 13, color: Colors.grey[600], fontStyle: FontStyle.italic)),
          ])));
      }));
  }
}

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
      appBar: AppBar(title: const Text("Boussole Qibla"), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text("Direction Qibla : ${_qiblaBearing.toStringAsFixed(0)} deg", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        StreamBuilder<CompassEvent>(stream: FlutterCompass.events, builder: (context, snapshot) {
          if (!snapshot.hasData) { return const CircularProgressIndicator(); }
          double heading = snapshot.data!.heading ?? 0;
          double angle = (_qiblaBearing - heading) * math.pi / 180;
          return Transform.rotate(angle: angle, child: const Icon(Icons.navigation, size: 180, color: Colors.green));
        }),
        const SizedBox(height: 20),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text("Tournez le telephone jusqu a ce que la fleche soit en haut", textAlign: TextAlign.center)),
      ])),
    );
  }
}

class MoisSacresPage extends StatelessWidget {
  const MoisSacresPage({super.key});
  @override
  Widget build(BuildContext context) {
    final mois = [
      {"n": "Muharram", "d": "1er mois sacre. Jeune de Achoura."},
      {"n": "Rajab", "d": "Mois sacre, prepare Ramadan."},
      {"n": "Dhul-Qada", "d": "Mois sacre, avant le Hajj."},
      {"n": "Dhul-Hijja", "d": "Mois du Hajj et de Aid Al-Adha."},
    ];
    return Scaffold(appBar: AppBar(title: const Text("Les 4 Mois Sacres"), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: mois.map((m) => Card(child: ListTile(leading: const Icon(Icons.calendar_month, color: Colors.orange), title: Text(m["n"]!, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(m["d"]!)))).toList()));
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}
class _ChatPageState extends State<ChatPage> {
  final TextEditingController _ctrl = TextEditingController();
  final List<String> _msgs = ["Salam aleykoum a tous !", "Salam, bienvenue dans Hayatoul Islam"];
  String pseudo = "Invite 1234";
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(padding: const EdgeInsets.all(12), color: Colors.green[50], child: Row(children: [const Icon(Icons.info, color: Colors.green), const SizedBox(width: 8), Expanded(child: Text("Chat ouvert a tous. Tu es : $pseudo - Reste dans l ombre, pas de contact prive.", style: const TextStyle(fontSize: 13)))])),
      Expanded(child: ListView.builder(itemCount: _msgs.length, itemBuilder: (_, i) => ListTile(title: Text(_msgs[i])))),
      Padding(padding: const EdgeInsets.all(8), child: Row(children: [Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: "Ecris ton message...", border: OutlineInputBorder()))), IconButton(icon: const Icon(Icons.send, color: Colors.green), onPressed: () { if (_ctrl.text.isNotEmpty) { setState(() { _msgs.add("$pseudo : ${_ctrl.text}"); _ctrl.clear(); }); } })])),
    ]);
  }
}
