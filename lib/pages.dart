import "package:flutter/material.dart";
import "package:share_plus/share_plus.dart";
import "quibla_page.dart";
import "tajwid_page.dart";
import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hayatoul Islam"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: const Color(0xFF0B6B3A),
                  borderRadius: BorderRadius.circular(16)),
              child: const Column(children: [
                Icon(Icons.mosque, size: 50, color: Colors.white),
                SizedBox(height: 8),
                Text("Assalamou Aleykoum",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text("Niger - 8 Regions",
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 8),
                Text("17 Decembre 2026 - 27 Joumada Al-Akhira 1447",
                    style: TextStyle(color: Colors.white, fontSize: 13)),
              ]),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                await Share.share(
                    "Telecharge Hayatoul Islam - Coran, Hadiths, Cours, Prieres, Tajwid : https://hayatoul-islam.app");
              },
              icon: const Icon(Icons.share),
              label: const Text("Partager l Appli APK"),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50)),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.explore, color: Color(0xFF0B6B3A)),
                title: const Text("Boussole Qibla"),
                subtitle: const Text("Direction de la Mecque depuis ta position"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => QiblaPage()));
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month, color: Color(0xFF0B6B3A)),
                title: const Text("Voir les 12 Mois Hijri"),
                subtitle: const Text("Mouharram, Safar, Rabi... Ramadan"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const MoisPage()));
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.menu_book, color: Color(0xFF0B6B3A)),
                title: const Text("Lire le Coran en Arabe"),
                subtitle: const Text("114 Sourates completes"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => QuranPage()));
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.volume_up, color: Color(0xFF0B6B3A)),
                title: const Text("Heures de Priere"),
                subtitle: const Text("Modifiables - Niger + Pays Musulmans"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => PrierePage()));
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.menu_book, color: Color(0xFF0B6B3A)),
                title: const Text("Tajwid - Cours de Lecture"),
                subtitle: const Text("Apprendre a lire le Coran correctement"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const TajwidPage()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MoisPage extends StatelessWidget {
  const MoisPage({super.key});
  @override
  Widget build(BuildContext context) {
    final mois = [
      "1. Mouharram - Mois sacre",
      "2. Safar",
      "3. Rabi Al-Awwal - Naissance du Prophete",
      "4. Rabi Al-Thani",
      "5. Joumada Al-Oula",
      "6. Joumada Al-Akhira",
      "7. Rajab - Mois sacre",
      "8. Chabane",
      "9. Ramadan - Mois du Jeune",
      "10. Chawwal - Fete Aid El-Fitr",
      "11. Dhoul Qida - Mois sacre",
      "12. Dhoul Hijja - Hajj - Aid El-Adha",
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Calendrier Hijri - 12 Mois")),
      body: ListView.builder(
        itemCount: mois.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text(mois[i]),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => MoisDetailPage(mois: mois[i])));
            },
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF0B6B3A),
              child: Text("${i + 1}",
                  style: const TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}

class HadithsPage extends StatelessWidget {
  const HadithsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final h = [
      ["1 - Les intentions", "D apres Omar ibn Al-Khattab, le Prophete (SAW) a dit : Les actes ne valent que par les intentions.", "Bukhari / Muslim"],
      ["2 - Jibril", "D apres Omar ibn Al-Khattab, nous etions assis chez le Prophete (SAW) quand Jibril est venu nous enseigner notre religion.", "Muslim"],
      ["3 - Les 5 piliers", "D apres Abdallah ibn Omar, le Prophete (SAW) a dit : L Islam est bati sur cinq.", "Bukhari / Muslim"],
      ["4 - La creation", "D apres Abdallah ibn Masoud, le Prophete (SAW) a dit : Chacun de vous est cree dans le ventre de sa mere.", "Bukhari / Muslim"],
      ["5 - Rejet des innovations", "D apres Aicha, le Prophete (SAW) a dit : Quiconque introduit dans notre affaire ce qui n en fait pas partie, cela est rejete.", "Bukhari / Muslim"],
      ["6 - Halal et Haram", "D apres An-Numan ibn Bachir, le Prophete (SAW) a dit : Le Halal est clair et le Haram est clair.", "Bukhari / Muslim"],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Hadiths - 40 Nawawi")),
      body: ListView.builder(
        itemCount: h.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text(h[i][0]),
            subtitle: Text("${h[i][1]}\n${h[i][2]}"),
          ),
        ),
      ),
    );
  }
}

class CoursPage extends StatelessWidget {
  const CoursPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cours = [
      ["Le Tawhid", "L unicite d Allah, base de l Islam. Clique pour lire le cours complet.", "Le Tawhid, c est croire qu Allah est Unique, sans associe. C est le premier pilier. Il y a 3 types : Tawhid Rouboubiya (Allah est le Createur), Tawhid Oulouhiya (Allah seul merite l adoration), Tawhid Asma wa Sifat (Les Noms et Attributs d Allah). Sans Tawhid, aucune action n est acceptee."],
      ["La Priere", "Comment faire les ablutions et la priere. Clique pour lire.", "1. Faire les ablutions. 2. Faire l intention. 3. Dire Allahu Akbar. 4. Lire Al-Fatiha. 5. Faire le Ruku. 6. Se relever. 7. Faire le Sujoud 2 fois. 8. S asseoir pour le Tachahoud. 9. Dire Salam. Il y a 5 prieres par jour : Fajr 2, Dhuhr 4, Asr 4, Maghrib 3, Icha 4."],
      ["Le Jeune - Ramadan", "Le Ramadan, ses regles et ses merites. Clique pour lire.", "Le jeune du Ramadan est obligatoire. On s abstient de manger, boire, et relations de Fajr a Maghrib. Le but est la Taqwa, la crainte d Allah. Celui qui jeune avec foi, Allah pardonne ses peches passes. Il faut aussi eviter les mauvais propos, la colere, le mensonge."],
      ["La Zakat", "L aumone obligatoire pour les pauvres. Clique pour lire.", "La Zakat est 2,5% de l epargne qui a depasse 1 an. Elle purifie la richesse. Elle est donnee aux pauvres, aux orphelins, aux voyageurs. Celui qui refuse la Zakat, sa richesse n est pas benie."],
      ["Le Hajj", "Le pelerinage a La Mecque. Clique pour lire.", "Le Hajj est obligatoire une fois dans la vie pour celui qui en a les moyens. Il se fait au mois de Dhoul Hijja. Arafat, Mouzdalifa, Mina, lapidation, Tawaf autour de la Kaaba. Le Hajj efface les peches comme le jour de la naissance."],
      ["La Vie du Prophete", "De La Mecque a Medine. Clique pour lire.", "Le Prophete Mohamed (SAW) est ne a La Mecque en 571. Il a recu la revelation a 40 ans. Il a migre a Medine (Hijra). Il a enseigne le Tawhid, la priere, la patience. Il est mort a Medine a 63 ans. Il est notre modele."],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Cours Islamiques - Approfondis")),
      body: ListView.builder(
        itemCount: cours.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.school, color: Color(0xFF0B6B3A)),
            title: Text(cours[i][0]),
            subtitle: Text(cours[i][1]),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => CoursDetailPage(titre: cours[i][0], texte: cours[i][2])));
            },
          ),
        ),
      ),
    );
  }
}

class CoursDetailPage extends StatelessWidget {
  final String titre;
  final String texte;
  const CoursDetailPage({super.key, required this.titre, required this.texte});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titre)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(texte, style: const TextStyle(fontSize: 17, height: 1.6)),
      ),
    );
  }
}

class MoisDetailPage extends StatelessWidget {
  final String mois;
  const MoisDetailPage({super.key, required this.mois});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(mois)),
      body: ListView.builder(
        itemCount: 30,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF0B6B3A),
              child: Text("${i + 1}", style: const TextStyle(color: Colors.white)),
            ),
            title: Text("Jour ${i + 1} - $mois"),
            subtitle: Text("Jour ${i + 1} du mois de $mois. Rappel : Priere, Dhikr, Lecture Coran."),
          ),
        ),
      ),
    );
  }
}

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quran")),
      body: const Center(child: Text("Page Quran - bientot")),
    );
  }
}

// ===== PRIERE - GPS + CORRECTIONS + 8 REGIONS + AUTRES PAYS =====
class Ville {
  final String nom;
  final String pays;
  final double lat;
  final double lng;
  const Ville(this.nom, this.pays, this.lat, this.lng);
}

class PrierePage extends StatefulWidget {
  const PrierePage({super.key});
  @override
  State<PrierePage> createState() => _PrierePageState();
}

class _PrierePageState extends State<PrierePage> {
  final List<Ville> villes = const [
    Ville('Niamey', 'Niger', 13.5127, 2.1125),
    Ville('Ayorou', 'Niger', 14.7333, 0.9167),
    Ville('Agadez', 'Niger', 16.9733, 7.9911),
    Ville('Diffa', 'Niger', 13.3154, 12.6094),
    Ville('Dosso', 'Niger', 13.0493, 3.1944),
    Ville('Maradi', 'Niger', 13.5000, 7.1000),
    Ville('Tahoua', 'Niger', 14.8892, 5.2664),
    Ville('Tillabéri', 'Niger', 14.2122, 1.4533),
    Ville('Zinder', 'Niger', 13.8053, 8.9884),
    Ville('Abuja', 'Nigeria', 9.0765, 7.3986),
    Ville('Lagos', 'Nigeria', 6.5244, 3.3792),
    Ville('Kano', 'Nigeria', 12.0022, 8.5919),
    Ville('Bamako', 'Mali', 12.6392, -8.0029),
    Ville('Ouagadougou', 'Burkina Faso', 12.3714, -1.5197),
    Ville('Cotonou', 'Bénin', 6.3708, 2.3912),
    Ville('Lomé', 'Togo', 6.1375, 1.2223),
    Ville('Accra', 'Ghana', 5.6037, -0.1870),
    Ville('Dakar', 'Sénégal', 14.7167, -17.4677),
    Ville('Abidjan', "Côte d'Ivoire", 5.3599, -4.0083),
    Ville('Conakry', 'Guinée', 9.6412, -13.5784),
    Ville("N'Djamena", 'Tchad', 12.1348, 15.0557),
    Ville('Yaoundé', 'Cameroun', 3.8480, 11.5021),
    Ville('Paris', 'France', 48.8566, 2.3522),
    Ville('La Mecque', 'Arabie Saoudite', 21.3891, 39.8579),
    Ville('Médine', 'Arabie Saoudite', 24.7136, 46.6753),
  ];

  late Ville selected = villes[0];
  DateTime selectedDate = DateTime.now();
  Map<String, int> offsets = {'Fajr': 0, 'Dhuhr': 0, 'Asr': 0, 'Maghrib': 0, 'Isha': 0};

  double? gpsLat;
  double? gpsLng;
  String gpsTexte = 'Position non détectée';
  bool useGps = false;

  Future<void> _detecterPosition() async {
    try {
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.deniedForever || perm == LocationPermission.denied) {
        setState(() => gpsTexte = 'Permission GPS refusée, choisis ta ville manuellement.');
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      setState(() {
        gpsLat = pos.latitude;
        gpsLng = pos.longitude;
        useGps = true;
        gpsTexte = 'Position : ${pos.latitude.toStringAsFixed(3)}, ${pos.longitude.toStringAsFixed(3)}';
      });
    } catch (e) {
      setState(() => gpsTexte = 'GPS non disponible, choisis ta ville.');
    }
  }

  String _fmt(DateTime? d) {
    if (d == null) return '--:--';
    return '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final coords = (useGps && gpsLat != null)
        ? Coordinates(gpsLat!, gpsLng!)
        : Coordinates(selected.lat, selected.lng);
    final params = CalculationMethod.muslim_world_league.getParameters();
    final times = PrayerTimes(coords, DateComponents.from(selectedDate), params);
    final base = {'Fajr': times.fajr, 'Dhuhr': times.dhuhr, 'Asr': times.asr, 'Maghrib': times.maghrib, 'Isha': times.isha};

    return Scaffold(
      appBar: AppBar(title: const Text('Prières - Modifiables')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _detecterPosition,
              icon: const Icon(Icons.my_location),
              label: const Text('Utiliser ma position - Horloge par localisation'),
            ),
            Text(gpsTexte),
            SwitchListTile(title: const Text('Utiliser ma position GPS'), value: useGps, onChanged: (v) => setState(() => useGps = v)),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  const Text('Ville : ', style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: DropdownButton<Ville>(value: selected, isExpanded: true, items: villes.map((v) => DropdownMenuItem(value: v, child: Text('${v.nom} - ${v.pays}'))).toList(), onChanged: (v) { if (v != null) setState(() { selected = v; useGps = false; }); })),
                ]),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Date : ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
                subtitle: const Text('Le calcul change chaque jour, ta correction reste.'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final d = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime(2025), lastDate: DateTime(2030));
                  if (d != null) setState(() => selectedDate = d);
                },
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: base.entries.map((e) {
                  final corrige = e.value.add(Duration(minutes: offsets[e.key]!));
                  final off = offsets[e.key]!;
                  final txtOff = off == 0 ? '+0' : (off > 0 ? '+$off' : '$off');
                  return Card(
                    child: ListTile(
                      title: Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('Correction : $txtOff min'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(icon: const Icon(Icons.remove), onPressed: () => setState(() => offsets[e.key] = offsets[e.key]! - 1)),
                        Text(_fmt(corrige), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => offsets[e.key] = offsets[e.key]! + 1)),
                      ]),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
