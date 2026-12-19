import "package:flutter/material.dart";
import "package:audioplayers/audioplayers.dart";
import "package:quran/quran.dart" as quran;
import "package:share_plus/share_plus.dart";
import "dart:math" as math;
import "package:flutter_compass/flutter_compass.dart";
import "package:firebase_core/firebase_core.dart";
import "package:cloud_firestore/cloud_firestore.dart";
import "azan_service.dart";
import 'services/notification_service.dart';
import 'chat_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await initAzanService();
  await NotificationService.init();
  await NotificationService.planifierNotifications();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, title: "Hayatoul Islam", theme: ThemeData(primaryColor: const Color(0xFF0B6B3A), scaffoldBackgroundColor: const Color(0xFFF7F3E8), useMaterial3: true, appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0B6B3A), foregroundColor: Colors.white)), home: const MainScreen());
  }
}

class MainScreen extends StatefulWidget { const MainScreen({super.key}); @override State<MainScreen> createState() => MainScreenState(); }
class MainScreenState extends State<MainScreen> {
  int index = 0;
  final List<Widget> pages = const [ HomePage(), HadithsPage(), CoursPage(), QuranPage(), PrierePage(), ChatPage() ];
  @override Widget build(BuildContext context) {
    return Scaffold(body: pages[index], bottomNavigationBar: BottomNavigationBar(currentIndex: index, type: BottomNavigationBarType.fixed, selectedItemColor: const Color(0xFF0B6B3A), unselectedItemColor: Colors.grey, onTap: (i) { setState(() { index = i; }); }, items: const [ BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"), BottomNavigationBarItem(icon: Icon(Icons.book), label: "Hadiths"), BottomNavigationBarItem(icon: Icon(Icons.school), label: "Cours"), BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Coran"), BottomNavigationBarItem(icon: Icon(Icons.mosque), label: "Prieres"), BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"), ]));
  }
}

class HomePage extends StatelessWidget { const HomePage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Hayatoul Islam"), centerTitle: true), body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
      ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset("assets/cover_niger.jpg", width: double.infinity, height: 200, fit: BoxFit.cover)),
      const SizedBox(height: 16),
      Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF0B6B3A), borderRadius: BorderRadius.circular(16)), child: const Column(children: [ Icon(Icons.mosque, size: 50, color: Colors.white), SizedBox(height: 8), Text("Assalamou Aleykoum", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), Text("Niger - 8 Régions", style: TextStyle(color: Colors.white70)), SizedBox(height: 8), Text("17 Decembre 2026 - 27 Joumada Al-Akhira 1447", style: TextStyle(color: Colors.white, fontSize: 13)), ])),
      const SizedBox(height: 16),
      ElevatedButton.icon(onPressed: () async { await Share.share("Telecharge Hayatoul Islam - Coran, Hadiths, Cours, Prieres, Chat : https://hayatoul-islam.app"); }, icon: const Icon(Icons.share), label: const Text("Partager l'Appli APK"), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50))),
      const SizedBox(height: 16),
      Card(child: ListTile(leading: const Icon(Icons.explore, color: Color(0xFF0B6B3A)), title: const Text("Boussole Qibla"), subtitle: const Text("Direction de la Mecque depuis ta position"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())); })),
      const SizedBox(height: 16),
      const Text("Calendrier Hijri - Mois Islamiques", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Card(child: ListTile(leading: const Icon(Icons.calendar_month, color: Color(0xFF0B6B3A)), title: const Text("Voir les 12 Mois Hijri"), subtitle: const Text("Mouharram, Safar, Rabi... Ramadan"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const MoisPage())); })),
      Card(child: ListTile(leading: const Icon(Icons.menu_book, color: Color(0xFF0B6B3A)), title: const Text("Lire le Coran en Arabe"), subtitle: const Text("114 Sourates completes"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage())); })),
      Card(child: ListTile(leading: const Icon(Icons.volume_up, color: Color(0xFF0B6B3A)), title: const Text("Heures de Priere"), subtitle: const Text("Modifiables - Niger + Pays Musulmans"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const PrierePage())); })),
      Card(child: ListTile(leading: const Icon(Icons.chat, color: Color(0xFF0B6B3A)), title: const Text("Chat Communauté"), subtitle: const Text("Discuter avec les frères et soeurs - Niger + Pays Musulmans"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage())); })),
    ])));
  }
}

class MoisPage extends StatelessWidget { const MoisPage({super.key});
  @override Widget build(BuildContext context) {
    final mois = ["1. Mouharram - Mois sacre", "2. Safar", "3. Rabi Al-Awwal - Naissance du Prophete", "4. Rabi Al-Thani", "5. Joumada Al-Oula", "6. Joumada Al-Akhira", "7. Rajab - Mois sacre", "8. Chabane", "9. Ramadan - Mois du Jeune", "10. Chawwal - Fete Aid El-Fitr", "11. Dhoul Qida - Mois sacre", "12. Dhoul Hijja - Hajj - Aid El-Adha"];
    return Scaffold(appBar: AppBar(title: const Text("Calendrier Hijri - 12 Mois")), body: ListView.builder(itemCount: mois.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(8), child: ListTile(title: Text(mois[i]), leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("${i+1}", style: const TextStyle(color: Colors.white)))))));
  }
}
class HadithsPage extends StatelessWidget { const HadithsPage({super.key});
  @override Widget build(BuildContext context) {
    final h = [
      ["1 - Les intentions", "D'apres Omar ibn Al-Khattab, le Prophete (SAW) a dit : Les actes ne valent que par les intentions.", "Bukhari / Muslim"],
      ["2 - Jibril", "D'apres Omar ibn Al-Khattab, nous etions assis chez le Prophete (SAW) quand Jibril est venu nous enseigner notre religion.", "Muslim"],
      ["3 - Les 5 piliers", "D'apres Abdallah ibn Omar, le Prophete (SAW) a dit : L'Islam est bati sur cinq.", "Bukhari / Muslim"],
      ["4 - La creation", "D'apres Abdallah ibn Mas'ud, le Prophete (SAW) a dit : Chacun de vous est cree dans le ventre de sa mere.", "Bukhari / Muslim"],
      ["5 - Rejet des innovations", "D'apres Aicha, le Prophete (SAW) a dit : Quiconque introduit dans notre affaire ce qui n'en fait pas partie, cela est rejete.", "Bukhari / Muslim"],
      ["6 - Halal et Haram", "D'apres An-Nu'man ibn Bachir, le Prophete (SAW) a dit : Le Halal est clair et le Haram est clair.", "Bukhari / Muslim"],
      ["7 - Le conseil", "D'apres Tamim Ad-Dari, le Prophete (SAW) a dit : La religion c'est le conseil sincere.", "Muslim"],
      ["8 - Le sang du musulman", "D'apres Abdallah ibn Mas'ud, le Prophete (SAW) a dit : Le sang d'un musulman est sacre sauf dans trois cas.", "Bukhari / Muslim"],
      ["9 - Ne te charge pas", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Ce que je vous ai interdit, eloignez-vous en. Ce que je vous ai ordonne, faites-en ce que vous pouvez.", "Bukhari / Muslim"],
      ["10 - Le bon gagne-pain", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Allah est Bon et n'accepte que le bon.", "Muslim"],
      ["11 - Eloigne-toi du doute", "D'apres Al-Hassan ibn Ali, le Prophete (SAW) a dit : Laisse ce qui
      class PrierePage extends StatefulWidget { const PrierePage({super.key}); @override State<PrierePage> createState() => PrierePageState(); }
class PrierePageState extends State<PrierePage> {
  String ville = "Niamey, Niger";
  Map<String, String> heures = {"Fajr":"05:15", "Dhuhr":"12:48", "Asr":"15:48", "Maghrib":"18:32", "Isha":"19:47"};
  final List<String> villes = [
    'Niamey, Niger', 'Tillabéri, Niger', 'Dosso, Niger', 'Tahoua, Niger', 'Maradi, Niger', 'Zinder, Niger', 'Diffa, Niger', 'Agadez, Niger',
    'Dakar, Sénégal', 'Bamako, Mali', 'Ouagadougou, Burkina Faso', 'Abuja, Nigeria', 'N’Djamena, Tchad', 'Alger, Algérie', 'Tripoli, Libye', 'Le Caire, Égypte', 'Rabat, Maroc', 'Nouakchott, Mauritanie', 'Conakry, Guinée', 'Abidjan, Côte d’Ivoire', 'Cotonou, Bénin', 'Lomé, Togo', 'Yaoundé, Cameroun',
    'La Mecque, Arabie Saoudite', 'Médine, Arabie Saoudite', 'Istanbul, Turquie', 'Dubaï, Émirats Arabes Unis', 'Doha, Qatar', 'Koweït City, Koweït', 'Jakarta, Indonésie', 'Kuala Lumpur, Malaisie', 'Islamabad, Pakistan', 'Dhaka, Bangladesh',
  ];
  void changerVille(String? v){ if(v==null) return; setState((){ ville=v; }); }
  void ajuster(String cle, int min){ List<String> p = heures[cle]!.split(":"); int h=int.parse(p[0]); int m=int.parse(p[1])+min; if(m>=60){m-=60; h++;} if(m<0){m+=60; h--;} setState((){ heures[cle]="${h.toString().padLeft(2,"0")}:${m.toString().padLeft(2,"0")}"; }); }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Prieres - Heures Modifiables")), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      Card(child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [ const Text("Ville : ", style: TextStyle(fontWeight: FontWeight.bold)), Expanded(child: DropdownButton<String>(value: ville, isExpanded: true, items: villes.map((v)=> DropdownMenuItem(value: v, child: Text(v, overflow: TextOverflow.ellipsis))).toList(), onChanged: changerVille)) ]))),
      const SizedBox(height: 10),
      Text("Ville sélectionnée : $ville", style: const TextStyle(fontWeight: FontWeight
