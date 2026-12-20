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
