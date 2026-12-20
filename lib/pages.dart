import "package:flutter/material.dart";
import "package:share_plus/share_plus.dart";
import "chat_page.dart";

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
                      MaterialPageRoute(builder: (_) => const QiblaPage()));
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
                      MaterialPageRoute(builder: (_) => const QuranPage()));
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
                      MaterialPageRoute(builder: (_) => const PrierePage()));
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
      ["7 - Le conseil", "D apres Tamim Ad-Dari, le Prophete (SAW) a dit : La religion c est le conseil sincere.", "Muslim"],
      ["8 - Le sang du musulman", "D apres Abdallah ibn Masoud, le Prophete (SAW) a dit : Le sang d un musulman est sacre sauf dans trois cas.", "Bukhari / Muslim"],
      ["9 - Ne te charge pas", "D apres Abu Hurayra, le Prophete (SAW) a dit : Ce que je vous ai interdit, eloignez-vous en.", "Bukhari / Muslim"],
      ["10 - Le bon gagne-pain", "D apres Abu Hurayra, le Prophete (SAW) a dit : Allah est Bon et n accepte que le bon.", "Muslim"],
      ["11 - Eloigne-toi du doute", "D apres Al-Hassan ibn Ali, le Prophete (SAW) a dit : Laisse ce qui te fait douter pour ce qui ne te fait pas douter.", "Tirmidhi"],
      ["12 - La pudeur", "D apres Abu Masoud, le Prophete (SAW) a dit : Si tu n as pas de pudeur, fais ce que tu veux.", "Bukhari"],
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
      ["Le Tawhid", "L unicite d Allah, base de l Islam."],
      ["La Priere", "Comment faire les ablutions et la priere."],
      ["Le Jeune", "Le Ramadan, ses regles et ses merites."],
      ["La Zakat", "L aumone obligatoire pour les pauvres."],
      ["Le Hajj", "Le pelerinage a La Mecque."],
      ["La Vie du Prophete", "De La Mecque a Medine."],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Cours Islamiques")),
      body: ListView.builder(
        itemCount: cours.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.school, color: Color(0xFF0B6B3A)),
            title: Text(cours[i][0]),
            subtitle: Text(cours[i][1]),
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
    final sourates = [
      "1. Al-Fatiha",
      "2. Al-Baqara",
      "3. Aal-e-Imran",
      "4. An-Nisa",
      "36. Ya-Sin",
      "55. Ar-Rahman",
      "67. Al-Mulk",
      "112. Al-Ikhlas",
      "113. Al-Falaq",
      "114. An-Nas",
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Coran - 114 Sourates")),
      body: ListView.builder(
        itemCount: sourates.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF0B6B3A),
              child: Text("${i + 1}",
                  style: const TextStyle(color: Colors.white)),
            ),
            title: Text(sourates[i]),
            subtitle: const Text("Lecture en Arabe"),
          ),
        ),
      ),
    );
  }
}

class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Boussole Qibla")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.explore, size: 120, color: Color(0xFF0B6B3A)),
            SizedBox(height: 16),
            Text("Direction de La Mecque",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Depuis Niamey, Niger : Nord-Est"),
          ],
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
      ["7 - Le conseil", "D apres Tamim Ad-Dari, le Prophete (SAW) a dit : La religion c est le conseil sincere.", "Muslim"],
      ["8 - Le sang du musulman", "D apres Abdallah ibn Masoud, le Prophete (SAW) a dit : Le sang d un musulman est sacre sauf dans trois cas.", "Bukhari / Muslim"],
      ["9 - Ne te charge pas", "D apres Abu Hurayra, le Prophete (SAW) a dit : Ce que je vous ai interdit, eloignez-vous en.", "Bukhari / Muslim"],
      ["10 - Le bon gagne-pain", "D apres Abu Hurayra, le Prophete (SAW) a dit : Allah est Bon et n accepte que le bon.", "Muslim"],
      ["11 - Eloigne-toi du doute", "D apres Al-Hassan ibn Ali, le Prophete (SAW) a dit : Laisse ce qui te fait douter pour ce qui ne te fait pas douter.", "Tirmidhi"],
      ["12 - La pudeur", "D apres Abu Masoud, le Prophete (SAW) a dit : Si tu n as pas de pudeur, fais ce que tu veux.", "Bukhari"],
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
      ["Le Tawhid", "L unicite d Allah, base de l Islam."],
      ["La Priere", "Comment faire les ablutions et la priere."],
      ["Le Jeune", "Le Ramadan, ses regles et ses merites."],
      ["La Zakat", "L aumone obligatoire pour les pauvres."],
      ["Le Hajj", "Le pelerinage a La Mecque."],
      ["La Vie du Prophete", "De La Mecque a Medine."],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Cours Islamiques")),
      body: ListView.builder(
        itemCount: cours.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.school, color: Color(0xFF0B6B3A)),
            title: Text(cours[i][0]),
            subtitle: Text(cours[i][1]),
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
    final sourates = [
      "1. Al-Fatiha",
      "2. Al-Baqara",
      "3. Aal-e-Imran",
      "4. An-Nisa",
      "36. Ya-Sin",
      "55. Ar-Rahman",
      "67. Al-Mulk",
      "112. Al-Ikhlas",
      "113. Al-Falaq",
      "114. An-Nas",
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Coran - 114 Sourates")),
      body: ListView.builder(
        itemCount: sourates.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF0B6B3A),
              child: Text("${i + 1}",
                  style: const TextStyle(color: Colors.white)),
            ),
            title: Text(sourates[i]),
            subtitle: const Text("Lecture en Arabe"),
          ),
        ),
      ),
    );
  }
}
