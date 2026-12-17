import "package:flutter/material.dart";
import "package:audioplayers/audioplayers.dart";
import "package:quran/quran.dart" as quran;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hayatoul Islam",
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int index = 0;
  final List<Widget> pages = const [
    HadithsPage(),
    CoursPage(),
    QuranPage(),
    PrierePage(),
    ChatPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Hadiths"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Cours"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Coran"),
          BottomNavigationBarItem(icon: Icon(Icons.mosque), label: "Prieres"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
        ],
      ),
    );
  }
}

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Coran - Texte Arabe"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: 114,
        itemBuilder: (context, i) {
          int n = i + 1;
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.teal, child: Text("$n", style: const TextStyle(color: Colors.white))),
              title: Text(quran.getSurahNameEnglish(n), style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Versets : ${quran.getVerseCount(n)}"),
              trailing: Text(quran.getSurahName(n), style: const TextStyle(fontSize: 22)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => SurahPage(num: n, name: quran.getSurahNameEnglish(n))));
              },
            ),
          );
        },
      ),
    );
  }
}

class SurahPage extends StatelessWidget {
  final int num;
  final String name;
  const SurahPage({super.key, required this.num, required this.name});
  @override
  Widget build(BuildContext context) {
    int count = quran.getVerseCount(num);
    return Scaffold(
      appBar: AppBar(title: Text(name), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: count,
        itemBuilder: (context, i) {
          int v = i + 1;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              "${quran.getVerse(num, v)}  [$v]",
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 22, height: 1.8),
            ),
          );
        },
      ),
    );
  }
}

class HadithsPage extends StatelessWidget {
  const HadithsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hadiths"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("Les actions ne valent que par les intentions - Bukhari", textAlign: TextAlign.center, style: TextStyle(fontSize: 18)))),
    );
  }
}

class CoursPage extends StatelessWidget {
  const CoursPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cours = ["Les 5 piliers", "Les ablutions", "La priere", "Les 99 noms", "Histoire du Prophete"];
    return Scaffold(
      appBar: AppBar(title: const Text("Cours"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: cours.length,
        itemBuilder: (c, i) => Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(cours[i]), leading: const Icon(Icons.school, color: Colors.teal))),
      ),
    );
  }
}

class PrierePage extends StatelessWidget {
  const PrierePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prieres - Niamey"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Card(child: ListTile(title: Text("Fajr - 05:12"))),
            const Card(child: ListTile(title: Text("Dhuhr - 12:45"))),
            const Card(child: ListTile(title: Text("Asr - 15:45"))),
            const Card(child: ListTile(title: Text("Maghrib - 18:30"))),
            const Card(child: ListTile(title: Text("Isha - 19:45"))),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                final p = AudioPlayer();
                await p.play(AssetSource("azan.mp3"));
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text("Tester lAzan - Ecouter le son"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat Islamique"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: const Center(child: Text("Pose ta question sur lIslam", style: TextStyle(fontSize: 18))),
    );
  }
}
