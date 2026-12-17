import "package:flutter/material.dart";
import "package:adhan/adhan.dart";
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
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  final List<Widget> _pages = const [
    HadithsPage(),
    CoursPage(),
    QuranPage(),
    PrierePage(),
    ChatPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _index = i),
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

// ============ CORAN ============

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Coran - Texte Arabe"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: 114,
        itemBuilder: (context, index) {
          int surahNumber = index + 1;
          String nameArabic = quran.getSurahName(surahNumber);
          String nameEnglish = quran.getSurahNameEnglish(surahNumber);
          int verseCount = quran.getVerseCount(surahNumber);
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.teal, child: Text("$surahNumber", style: const TextStyle(color: Colors.white))),
              title: Text(nameEnglish, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("$verseCount versets"),
              trailing: Text(nameArabic, style: const TextStyle(fontSize: 22, fontFamily: "serif")),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => SurahDetailPage(surahNumber: surahNumber, surahName: nameEnglish, surahNameArabic: nameArabic)));
              },
            ),
          );
        },
      ),
    );
  }
}

class SurahDetailPage extends StatelessWidget {
  final int surahNumber;
  final String surahName;
  final String surahNameArabic;
  const SurahDetailPage({super.key, required this.surahNumber, required this.surahName, required this.surahNameArabic});

  @override
  Widget build(BuildContext context) {
    int count = quran.getVerseCount(surahNumber);
    return Scaffold(
      appBar: AppBar(title: Text("$surahName - $surahNameArabic"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (surahNumber != 1 && surahNumber != 9)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), textDirection: TextDirection.rtl),
              ),
            for (int i = 1; i <= count; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RichText(
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 22, color: Colors.black87, height: 1.8),
                    children: [
                      TextSpan(text: quran.getVerse(surahNumber, i)),
                      TextSpan(text: "  ﴿$i﴾  ", style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============ HADITHS ============

class HadithsPage extends StatelessWidget {
  const HadithsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hadiths"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("Les actions ne valent que par les intentions. - Bukhari", textAlign: TextAlign.center, style: TextStyle(fontSize: 18)))),
    );
  }
}

// ============ COURS ============

class CoursPage extends StatelessWidget {
  const CoursPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cours = ["Les 5 piliers", "Comment faire les ablutions", "Comment faire la priere", "Les 99 noms dAllah", "Histoire du Prophete"];
    return Scaffold(
      appBar: AppBar(title: const Text("Cours"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: cours.length,
        itemBuilder: (c, i) => Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(cours[i]), leading: const Icon(Icons.school, color: Colors.teal))),
      ),
    );
  }
}

// ============ PRIERES + AZAN ============

class PrierePage extends StatefulWidget {
  const PrierePage({super.key});
  @override
  State<PrierePage> createState() => _PrierePageState();
}

class _PrierePageState extends State<PrierePage> {
  final player = AudioPlayer();
  bool isPlaying = false;

  Future<void> testAzan() async {
    try {
      if (isPlaying) {
        await player.stop();
        setState(() => isPlaying = false);
      } else {
        await player.play(AssetSource("azan.mp3"));
        setState(() => isPlaying = true);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prieres - Niamey"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Card(child: ListTile(title: Text("Fajr - 05:12"), leading: Icon(Icons.wb_twilight))),
            const Card(child: ListTile(title: Text("Dhuhr - 12:45"), leading: Icon(Icons.wb_sunny
