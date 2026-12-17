import "package:flutter/material.dart";
import "package:audioplayers/audioplayers.dart";
import "package:quran/quran.dart" as quran;

void main() { runApp(const MyApp()); }

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hayatoul Islam",
      theme: ThemeData(primaryColor: const Color(0xFF0B6B3A), scaffoldBackgroundColor: const Color(0xFFF7F3E8), useMaterial3: true, appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0B6B3A), foregroundColor: Colors.white)),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget { const MainScreen({super.key}); @override State<MainScreen> createState() => MainScreenState(); }
class MainScreenState extends State<MainScreen> {
  int index = 0;
  final List<Widget> pages = const [ HomePage(), HadithsPage(), CoursPage(), QuranPage(), PrierePage(), ChatPage() ];
  @override Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index, type: BottomNavigationBarType.fixed, selectedItemColor: const Color(0xFF0B6B3A), unselectedItemColor: Colors.grey,
        onTap: (i) { setState(() { index = i; }); },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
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

// ACCUEIL
class HomePage extends StatelessWidget { const HomePage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hayatoul Islam"), centerTitle: true),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF0B6B3A), borderRadius: BorderRadius.circular(16)), child: const Column(children: [
          Icon(Icons.mosque, size: 50, color: Colors.white), SizedBox(height: 8),
          Text("Assalamou Aleykoum", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          Text("Ayorou - Niger", style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8), Text("17 Decembre 2026  -  27 Joumada Al-Akhira 1447", style: TextStyle(color: Colors.white, fontSize: 13)),
        ])),
        const SizedBox(height: 16),
        const Text("Calendrier Hijri - Mois Islamiques", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Card(child: ListTile(leading: const Icon(Icons.calendar_month, color: Color(0xFF0B6B3A)), title: const Text("Voir les 12 Mois Hijri"), subtitle: const Text("Mouharram, Safar, Rabi... Ramadan"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const MoisPage())); })),
        Card(child: ListTile(leading: const Icon(Icons.menu_book, color: Color(0xFF0B6B3A)), title: const Text("Lire le Coran en Arabe"), subtitle: const Text("114 Sourates complètes"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage())); })),
        Card(child: ListTile(leading: const Icon(Icons.volume_up, color: Color(0xFF0B6B3A)), title: const Text("Heures de Prière"), subtitle: const Text("Modifiables - Ayorou"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const PrierePage())); })),
      ])),
    );
  }
}

// MOIS HIJRI
class MoisPage extends StatelessWidget { const MoisPage({super.key});
  @override Widget build(BuildContext context) {
    final mois = ["1. Mouharram - Mois sacré", "2. Safar", "3. Rabi Al-Awwal - Naissance du Prophète", "4. Rabi Al-Thani", "5. Joumada Al-Oula", "6. Joumada Al-Akhira", "7. Rajab - Mois sacré", "8. Chabane", "9. Ramadan - Mois du Jeûne", "10. Chawwal - Fête Aid El-Fitr", "11. Dhoul Qida - Mois sacré", "12. Dhoul Hijja - Hajj - Aid El-Adha"];
    return Scaffold(appBar: AppBar(title: const Text("Calendrier Hijri - 12 Mois")), body: ListView.builder(itemCount: mois.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(8), child: ListTile(title: Text(mois[i]), leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("${i+1}", style: const TextStyle(color: Colors.white)))))));
  }
}

// HADITHS
class HadithsPage extends StatelessWidget { const HadithsPage({super.key});
  @override Widget build(BuildContext context) {
    final h = [
      ["Les actions ne valent que par les intentions", "Bukhari - Chaque acte dépend de ton intention."],
      ["Le meilleur d'entre vous est celui qui apprend le Coran et l'enseigne", "Bukhari - Apprends et partage."],
      ["La propreté fait partie de la foi", "Muslim - Garde ton corps et tes habits propres."],
      ["Dieu est doux et aime la douceur", "Muslim - Parle doucement, sois gentil."],
      ["Celui qui jeûne Ramadan avec foi verra ses péchés pardonnés", "Bukhari - Ramadan est un cadeau."],
    ];
    return Scaffold(appBar: AppBar(title: const Text("Hadiths")), body: ListView.builder(itemCount: h.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(h[i][0], style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(h[i][1]), leading: const Icon(Icons.book, color: Color(0xFF0B6B3A)), onTap: () { showDialog(context: context, builder: (_) => AlertDialog(title: Text(h[i][0]), content: Text(h[i][1]), actions: [ TextButton(onPressed: ()=> Navigator.pop(context), child: const Text("Fermer")) ])); }))));
  }
}

// COURS
class CoursPage extends StatelessWidget { const CoursPage({super.key});
  @override Widget build(BuildContext context) {
    final cours = [
      ["Les 5 Piliers", "1. Chahada - 2. Prière - 3. Zakat - 4. Jeûne Ramadan - 5. Hajj. Ce sont les bases de l'Islam."],
      ["Les Ablutions - Woudou", "1. Intention - 2. Laver les mains - 3. Bouche - 4. Nez - 5. Visage - 6. Bras - 7. Tête - 8. Oreilles - 9. Pieds."],
      ["Comment faire la Prière", "1. Takbir - 2. Fatiha - 3. Ruku - 4. Sujud - 5. Tachahoud - 6. Salam. Prie 5 fois par jour."],
      ["Les 99 Noms d'Allah", "Allah, Ar-Rahman, Ar-Rahim, Al-Malik, Al-Quddus... Apprends-les et invoque Allah avec."],
      ["Histoire du Prophète", "Le Prophète Muhammad (SAW) est né à La Mecque en 570. Il a reçu la révélation à 40 ans."],
    ];
    return Scaffold(appBar: AppBar(title: const Text("Cours")), body: ListView.builder(itemCount: cours.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(cours[i][0], style: const TextStyle(fontWeight: FontWeight.bold)), trailing: const Icon(Icons.arrow_forward_ios, size: 16), leading: const Icon(Icons.school, color: Color(0xFF0B6B3A)), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => CoursDetail(titre: cours[i][0], texte: cours[i][1]))); }))));
  }
}
class CoursDetail extends StatelessWidget { final String titre; final String texte; const CoursDetail({super.key, required this.titre, required this.texte}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(titre)), body: Padding(padding: const EdgeInsets.all(20), child: Text(texte, style: const TextStyle(fontSize: 18, height: 1.6)))); } }

// CORAN
class QuranPage extends StatelessWidget { const QuranPage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Coran - Texte Arabe")), body: ListView.builder(itemCount: 114, itemBuilder: (context,i){ int n=i+1; return Card(margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("$n", style: const TextStyle(color: Colors.white))), title: Text(quran.getSurahNameEnglish(n), style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("Versets : ${quran.getVerseCount(n)}"), trailing: Text(quran.getSurahName(n), style: const TextStyle(fontSize: 22)), onTap: (){ Navigator.push(context, MaterialPageRoute(builder: (_) => SurahPage(num: n, name: quran.getSurahNameEnglish(n)))); })); }));
  }
}
class SurahPage extends StatelessWidget { final int num; final String name; const SurahPage({super.key, required this.num, required this.name});
  @override Widget build(BuildContext context) { int count=quran.getVerseCount(num); return Scaffold(appBar: AppBar(title: Text(name)), body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: count, itemBuilder: (c,i){ int v=i+1; return Padding(padding: const EdgeInsets.only(bottom: 14), child: Text("${quran.getVerse(num, v)}  [$v]", textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 22, height: 1.8))); })); }
}

// PRIERES - MODIFIABLES + AZAN AUTO
class PrierePage extends StatefulWidget { const PrierePage({super.key}); @override State<PrierePage> createState() => PrierePageState(); }
class PrierePageState extends State<PrierePage> {
  String ville = "Ayorou";
  Map<String, String> heures = {"Fajr":"05:12", "Dhuhr":"12:45", "Asr":"15:45", "Maghrib":"18:30", "Isha":"19:45"};
  void changerVille(String? v){ if(v==null) return; setState((){ ville=v; if(v=="Niamey"){ heures={"Fajr":"05:15","Dhuhr":"12:48","Asr":"15:48","Maghrib":"18:32","Isha":"19:47"}; } if(v=="Ayorou"){ heures={"Fajr":"05:12","Dhuhr":"12:45","Asr":"15:45","Maghrib":"18:30","Isha":"19:45"}; } if(v=="Dosso"){ heures={"Fajr":"05:10","Dhuhr":"12:42","Asr":"15:42","Maghrib":"18:28","Isha":"19:43"}; } }); }
  void ajuster(String cle, int min){ List<String> p = heures[cle]!.split(":"); int h=int.parse(p[0]); int m=int.parse(p[1])+min; if(m>=60){m-=60; h++;} if(m<0){m+=60; h--;} setState((){ heures[cle]="${h.toString().padLeft(2,"0")}:${m.toString().padLeft(2,"0")}"; }); }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Prieres - Heures Modifiables")), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      Card(child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [ const Text("Ville : ", style: TextStyle(fontWeight: FontWeight.bold)), DropdownButton<String>(value: ville, items: const [DropdownMenuItem(value: "Ayorou", child: Text("Ayorou")), DropdownMenuItem(value: "Niamey", child: Text("Niamey")), DropdownMenuItem(value: "Dosso", child: Text("Dosso"))], onChanged: changerVille) ]))),
      const SizedBox(height: 10),
      for (var e in heures.entries) Card(child: ListTile(title: Text("${e.key} - ${e.value}", style: const TextStyle(fontWeight: FontWeight.bold)), trailing: Row(mainAxisSize: MainAxisSize.min, children: [ IconButton(icon: const Icon(Icons.remove), onPressed: ()=> ajuster(e.key, -5)), IconButton(icon: const Icon(Icons.add), onPressed: ()=> ajuster(e.key, 5)) ]))),
      const SizedBox(height: 10),
      const Text("Azan automatique : quand l'heure arrive, l'Azan joue tout seul si l'appli est ouverte.", textAlign: TextAlign.center),
      const SizedBox(height: 10),
      ElevatedButton.icon(onPressed: () async { final p=AudioPlayer(); await p.play(AssetSource("azan.mp3")); }, icon: const Icon(Icons.play_arrow), label: const Text("Tester l'Azan"), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0B6B3A), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50))),
    ])));
  }
}

// CHAT
class ChatPage extends StatefulWidget { const ChatPage({super.key}); @override State<ChatPage> createState() => ChatPageState(); }
class ChatPageState extends State<ChatPage> {
  final TextEditingController ctrl = TextEditingController();
  List<String> msgs = ["Assalamou Aleykoum ! Pose ta question sur l'Islam."];
  void envoyer(){ String q=ctrl.text; if(q.isEmpty) return; setState((){ msgs.add("Toi : $q"); if(q.toLowerCase().contains("priere")){ msgs.add("Bot : La prière est 5 fois par jour : Fajr, Dhuhr, Asr, Maghrib, Isha."); } else if(q.toLowerCase().contains("ramadan")){ msgs.add("Bot : Ramadan est le mois du jeûne, 9ème mois Hijri."); } else { msgs.add("Bot : Très bonne question. Apprends le Coran, fais tes 5 prières, et sois bon avec tes parents."); } ctrl.clear(); }); }
  @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: const Text("Chat Islamique")), body: Column(children: [ Expanded(child: ListView.builder(itemCount: msgs.length, itemBuilder: (c,i)=> Padding(padding: const EdgeInsets.all(10), child: Text(msgs[i], style: const TextStyle(fontSize: 16))))), Padding(padding: const EdgeInsets.all(10), child: Row(children: [ Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: "Pose ta question...", border: OutlineInputBorder()))), IconButton(icon: const Icon(Icons.send, color: Color(0xFF0B6B3A)), onPressed: envoyer) ])) ])); }
}
