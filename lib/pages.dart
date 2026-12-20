import "package:flutter/material.dart";
import "package:share_plus/share_plus.dart";
import "chat_page.dart";
import "quibla_page.dart";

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
                    "Telecharge Hayatoul Islam - Coran, Hadiths, Cours, Prieres, Chat : https://hayatoul-islam.app");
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
                leading: const Icon(Icons.chat, color: Color(0xFF0B6B3A)),
                title: const Text("Chat Communaute"),
                subtitle: const Text("Discuter avec les freres et soeurs"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ChatPage()));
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

class PrierePage extends StatelessWidget {
  const PrierePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Priere")),
      body: const Center(child: Text("Page Priere - bientot")),
    );
  }
}
