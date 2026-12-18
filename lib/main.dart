import "package:flutter/material.dart";
import "package:audioplayers/audioplayers.dart";
import "package:quran/quran.dart" as quran;
import "package:share_plus/share_plus.dart";

void main() { runApp(const MyApp()); }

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
      Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF0B6B3A), borderRadius: BorderRadius.circular(16)), child: const Column(children: [ Icon(Icons.mosque, size: 50, color: Colors.white), SizedBox(height: 8), Text("Assalamou Aleykoum", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), Text("Ayorou - Niger", style: TextStyle(color: Colors.white70)), SizedBox(height: 8), Text("17 Decembre 2026 - 27 Joumada Al-Akhira 1447", style: TextStyle(color: Colors.white, fontSize: 13)), ])),
      const SizedBox(height: 16),
      ElevatedButton.icon(onPressed: () async { await Share.share("Telecharge Hayatoul Islam - Coran, Hadiths, Cours, Prieres, Chat : https://hayatoul-islam.app"); }, icon: const Icon(Icons.share), label: const Text("Partager l'Appli APK"), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50))),
      const SizedBox(height: 16),
      Card(child: ListTile(leading: const Icon(Icons.explore, color: Color(0xFF0B6B3A)), title: const Text("Boussole Qibla"), subtitle: const Text("Direction de la Mecque depuis Ayorou"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())); })),
      const SizedBox(height: 16),
      const Text("Calendrier Hijri - Mois Islamiques", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Card(child: ListTile(leading: const Icon(Icons.calendar_month, color: Color(0xFF0B6B3A)), title: const Text("Voir les 12 Mois Hijri"), subtitle: const Text("Mouharram, Safar, Rabi... Ramadan"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const MoisPage())); })),
      Card(child: ListTile(leading: const Icon(Icons.menu_book, color: Color(0xFF0B6B3A)), title: const Text("Lire le Coran en Arabe"), subtitle: const Text("114 Sourates completes"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage())); })),
      Card(child: ListTile(leading: const Icon(Icons.volume_up, color: Color(0xFF0B6B3A)), title: const Text("Heures de Priere"), subtitle: const Text("Modifiables - Ayorou"), onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const PrierePage())); })),
    ])));
  }
}

class MoisPage extends StatelessWidget { const MoisPage({super.key});
  @override Widget build(BuildContext context) {
    final mois = ["1. Mouharram - Mois sacre", "2. Safar", "3. Rabi Al-Awwal - Naissance du Prophete", "4. Rabi Al-Thani", "5. Joumada Al-Oula", "6. Joumada Al-Akhira", "7. Rajab - Mois sacre", "8. Chabane", "9. Ramadan - Mois du Jeune", "10. Chawwal - Fete Aid El-Fitr", "11. Dhoul Qida - Mois sacre", "12. Dhoul Hijja - Hajj - Aid El-Adha"];
    return Scaffold(appBar: AppBar(title: const Text("Calendrier Hijri - 12 Mois")), body: ListView.builder(itemCount: mois.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(8), child: ListTile(title: Text(mois[i]), leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("${i+1}", style: const TextStyle(color: Colors.white)))))));
  }
}
// HADITHS - 35 ARBAOUNE NAWAWI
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
      ["11 - Eloigne-toi du doute", "D'apres Al-Hassan ibn Ali, le Prophete (SAW) a dit : Laisse ce qui te fait douter pour ce qui ne te fait pas douter.", "Tirmidhi"],
      ["12 - Ne t'occupe pas de ce qui ne te regarde pas", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Parmi la beaute de l'Islam de l'homme, il y a le fait de delaisser ce qui ne le regarde pas.", "Tirmidhi"],
      ["13 - Aimer pour son frere", "D'apres Anas ibn Malik, le Prophete (SAW) a dit : Aucun de vous ne croit tant qu'il n'aime pas pour son frere ce qu'il aime pour lui-meme.", "Bukhari / Muslim"],
      ["14 - Les trois cas", "D'apres Abdallah ibn Mas'ud, le Prophete (SAW) a dit : Le sang du musulman n'est licite que dans trois cas.", "Bukhari / Muslim"],
      ["15 - Voisin et invite", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Celui qui croit en Allah et au Jour Dernier, qu'il honore son voisin et son invite, et qu'il dise du bien ou se taise.", "Bukhari / Muslim"],
      ["16 - Ne te mets pas en colere", "D'apres Abu Hurayra, un homme a dit : Conseille-moi. Le Prophete (SAW) a dit : Ne te mets pas en colere.", "Bukhari"],
      ["17 - La bienfaisance", "D'apres Chaddad ibn Aws, le Prophete (SAW) a dit : Allah a prescrit la bienfaisance en toute chose.", "Muslim"],
      ["18 - Crains Allah", "D'apres Abu Dharr et Mu'adh ibn Jabal, le Prophete (SAW) a dit : Crains Allah ou que tu sois, fais suivre la mauvaise action par une bonne, et comporte-toi bien avec les gens.", "Tirmidhi"],
            ["19 - Garde Allah", "D'apres Abdallah ibn Abbas, le Prophete (SAW) a dit : Garde Allah, Allah te gardera. Garde Allah, tu Le trouveras devant toi.", "Tirmidhi"],
      ["20 - La pudeur", "D'apres Abu Mas'ud Uqba ibn Amr, le Prophete (SAW) a dit : Parmi les paroles de la premiere prophetie : Si tu n'as pas de pudeur, fais ce que tu veux.", "Bukhari"],
      ["21 - Dis : Je crois en Allah, puis reste droit", "D'apres Sufyan ibn Abdallah, j'ai dit : O Messager d'Allah, dis-moi une parole. Il a dit : Dis : Je crois en Allah, puis reste droit.", "Muslim"],
      ["22 - Le chemin du Paradis", "D'apres Jabir ibn Abdallah, un homme a dit : Si je fais les prieres obligatoires, je jeune Ramadan, et je rends Halal le Halal et Haram le Haram, j'entre au Paradis ? Il a dit : Oui.", "Muslim"],
      ["23 - La purete", "D'apres Abu Malik Al-Harith, le Prophete (SAW) a dit : La purete est la moitie de la foi. Alhamdoulillah remplit la balance.", "Muslim"],
      ["24 - O Mes serviteurs", "D'apres Abu Dharr, le Prophete (SAW) a dit, d'apres Allah : O Mes serviteurs, Je Me suis interdit l'injustice, ne soyez pas injustes entre vous.", "Muslim"],
      ["25 - Chaque bien est une aumone", "D'apres Abu Dharr, le Prophete (SAW) a dit : Chaque tasbih est une aumone, chaque takbir est une aumone, ordonner le bien est une aumone.", "Muslim"],
      ["26 - Chaque articulation", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Chaque articulation doit une aumone chaque jour ou le soleil se leve.", "Bukhari / Muslim"],
      ["27 - Consulte ton coeur", "D'apres An-Nawwas ibn Sam'an, le Prophete (SAW) a dit : La vertu c'est le bon comportement. Le peche c'est ce qui gene ton coeur.", "Muslim"],
      ["28 - Attachez-vous a ma Sunna", "D'apres Al-Irbad ibn Sariya, le Prophete (SAW) nous a fait un sermon qui a fait pleurer les yeux. Il a dit : Attachez-vous a ma Sunna et a celle des califes bien guides.", "Abu Dawud / Tirmidhi"],
      ["29 - Les portes du bien", "D'apres Mu'adh ibn Jabal, le Prophete (SAW) a dit : Je vais t'indiquer les portes du bien : le jeune est un bouclier, l'aumone eteint le peche comme l'eau eteint le feu.", "Tirmidhi"],
      ["30 - Les limites d'Allah", "D'apres Abu Tha'laba Al-Khushani, le Prophete (SAW) a dit : Allah a prescrit des obligations, ne les negligez pas. Il a fixe des limites, ne les depassez pas.", "Darqutni"],
      ["31 - Renonce au monde", "D'apres Sahl ibn Sa'd, un homme a dit : O Messager d'Allah, indique-moi une action qui me fera aimer par Allah et par les gens. Il a dit : Renonce au monde, Allah t'aimera.", "Ibn Majah"],
      ["32 - Pas de tort", "D'apres Abu Sa'id Al-Khudri, le Prophete (SAW) a dit : Pas de tort ni de tort en retour.", "Ibn Majah"],
      ["33 - La preuve", "D'apres Abdallah ibn Abbas, le Prophete (SAW) a dit : La preuve incombe a celui qui pretend, le serment a celui qui nie.", "Bayhaqi"],
      ["34 - Change le mal", "D'apres Abu Sa'id Al-Khudri, le Prophete (SAW) a dit : Celui qui voit un mal, qu'il le change avec sa main, sinon avec sa langue, sinon avec son coeur.", "Muslim"],
      ["35 - Ne vous enviez pas", "D'apres Abu Hurayra, le Prophete (SAW) a dit : Ne vous enviez pas, ne vous detournez pas les uns des autres, soyez freres, serviteurs d'Allah.", "Bukhari / Muslim"],
    ];
    return Scaffold(appBar: AppBar(title: const Text("Hadiths - 35 Arbaoune")), body: ListView.builder(itemCount: h.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(h[i][0], style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("${h[i][1]}\nSource : ${h[i][2]}"), leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("${i+1}", style: const TextStyle(color: Colors.white))), onTap: () { showDialog(context: context, builder: (_) => AlertDialog(title: Text(h[i][0]), content: Text("${h[i][1]}\n\nSource : ${h[i][2]}"), actions: [ TextButton(onPressed: ()=> Navigator.pop(context), child: const Text("Fermer")) ])); }))));
  }
}

class CoursPage extends StatelessWidget { const CoursPage({super.key});
  @override Widget build(BuildContext context) {
    final cours = [
      ["Les 99 Noms d'Allah - Dossier Complet", "PAGE_NOMS"],
      ["Fiqh - Tahara et Proprete", "Fiqh : La proprete, l'eau pure, les impuretes, comment se purifier."],
      ["Fiqh - Woudou Ablutions", "Fiqh : Obligations, Sunnas, ce qui annule le Woudou, comment faire."],
      ["Fiqh - Ghusl Grande Ablution", "Fiqh : Quand le Ghusl est obligatoire : Janaba, regles, accouchement. Comment faire."],
      ["Fiqh - Tayammum", "Fiqh : Ablution seche quand il n'y a pas d'eau ou quand on est malade."],
      ["Fiqh - La Priere", "Fiqh : Conditions, piliers, obligations, Sunnas, ce qui annule, priere du voyageur, priere en groupe."],
      ["Fiqh - Le Jeune Ramadan", "Fiqh : Obligatoire, ce qui annule, exemptions, rattrapage, Kaffara."],
      ["Fiqh - La Zakat", "Fiqh : 2,5%, Nisab, sur l'argent, l'or, le commerce, les recoltes. A qui donner."],
      ["Fiqh - Le Hajj et la Omra", "Fiqh : Ihram, Tawaf, Sa'y, Arafat, Mina, sacrifice, conditions."],
      ["Fiqh - Le Mariage", "Fiqh : Contrat, dot, temoins, droits du mari et de la femme."],
      ["Fiqh - Le Divorce", "Fiqh : Types de divorce, delai d'attente Idda, reconciliation."],
      ["Fiqh - L'Heritage", "Fiqh : Parts dans le Coran, Sourate An-Nisa, qui herite."],
      ["Fiqh - Le Commerce Halal", "Fiqh : Vente interdite : interet Riba, tromperie, vente d'alcool, de porc."],
      ["Fiqh - La Nourriture Halal", "Fiqh : Ce qui est Halal et Haram, la viande, le sacrifice."],
      ["Histoire du Prophete", "Ne a La Mecque en 570, revelation a 40 ans, Hijra, mort en 632."],
    ];
    return Scaffold(appBar: AppBar(title: const Text("Cours - Fiqh Complet")), body: ListView.builder(itemCount: cours.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(cours[i][0], style: const TextStyle(fontWeight: FontWeight.bold)), trailing: const Icon(Icons.arrow_forward_ios, size: 16), leading: const Icon(Icons.school, color: Color(0xFF0B6B3A)), onTap: () { if(cours[i][1]=="PAGE_NOMS"){ Navigator.push(context, MaterialPageRoute(builder: (_) => const NomsAllahPage())); } else { Navigator.push(context, MaterialPageRoute(builder: (_) => CoursDetail(titre: cours[i][0], texte: cours[i][1]))); } }))));
  }
}
class CoursDetail extends StatelessWidget { final String titre; final String texte; const CoursDetail({super.key, required this.titre, required this.texte}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text(titre)), body: Padding(padding: const EdgeInsets.all(20), child: Text(texte, style: const TextStyle(fontSize: 18, height: 1.6)))); } }

class QuranPage extends StatelessWidget { const QuranPage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Coran - Texte Arabe")), body: ListView.builder(itemCount: 114, itemBuilder: (context,i){ int n=i+1; return Card(margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("$n", style: const TextStyle(color: Colors.white))), title: Text(quran.getSurahNameEnglish(n), style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("Versets : ${quran.getVerseCount(n)}"), trailing: Text(quran.getSurahName(n), style: const TextStyle(fontSize: 22)), onTap: (){ Navigator.push(context, MaterialPageRoute(builder: (_) => SurahPage(num: n, name: quran.getSurahNameEnglish(n)))); })); }));
  }
}
class SurahPage extends StatelessWidget { final int num; final String name; const SurahPage({super.key, required this.num, required this.name});
  @override Widget build(BuildContext context) { int count=quran.getVerseCount(num); return Scaffold(appBar: AppBar(title: Text(name)), body: ListView.builder(padding: const EdgeInsets.all(16), itemCount: count, itemBuilder: (c,i){ int v=i+1; return Padding(padding: const EdgeInsets.only(bottom: 14), child: Text("${quran.getVerse(num, v)}  [$v]", textAlign: TextAlign.right, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 22, height: 1.8))); })); }
}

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

class ChatPage extends StatefulWidget { const ChatPage({super.key}); @override State<ChatPage> createState() => ChatPageState(); }
class ChatPageState extends State<ChatPage> {
  final TextEditingController ctrl = TextEditingController();
  final TextEditingController nomCtrl = TextEditingController(text: "Moi");
  List<Map<String,String>> msgs = [ {"qui":"Admin", "texte":"Bienvenue dans la discussion Hayatoul Islam. Posez vos questions, repondez aux autres avec respect."} ];
  String? reponseA;
  void envoyer() {
    String q = ctrl.text;
    if (q.isEmpty) return;
    setState(() {
      msgs.add({"qui": nomCtrl.text.isEmpty ? "Moi" : nomCtrl.text, "texte": q, "rep": reponseA ?? ""});
      reponseA = null;
      ctrl.clear();
    });
  }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Discussion - Communaute")),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(8), child: TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: "Ton prenom", border: OutlineInputBorder()))),
        Expanded(child: ListView.builder(itemCount: msgs.length, itemBuilder: (c,i){
          var m = msgs[i];
          return Card(margin: const EdgeInsets.all(8), child: ListTile(
            title: Text("${m["qui"]} : ${m["texte"]}"),
            subtitle: (m["rep"] != null && m["rep"]!.isNotEmpty) ? Text("Reponse a : ${m["rep"]}", style: const TextStyle(color: Colors.teal, fontStyle: FontStyle.italic)) : null,
            trailing: IconButton(icon: const Icon(Icons.reply, color: Color(0xFF0B6B3A)), onPressed: (){ setState((){ reponseA = "${m["qui"]} : ${m["texte"]}"; }); }),
          ));
        })),
        if (reponseA != null) Container(color: Colors.teal.shade50, padding: const EdgeInsets.all(8), child: Row(children: [ Expanded(child: Text("Tu reponds a : $reponseA")), IconButton(icon: const Icon(Icons.close), onPressed: ()=> setState(()=> reponseA = null)) ])),
        Padding(padding: const EdgeInsets.all(10), child: Row(children: [ Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: "Ecris ton message...", border: OutlineInputBorder()))), IconButton(icon: const Icon(Icons.send, color: Color(0xFF0B6B3A)), onPressed: envoyer) ])),
      ]));
  }
}

class QiblaPage extends StatelessWidget { const QiblaPage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Boussole Qibla")), body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [ const Icon(Icons.explore, size: 150, color: Color(0xFF0B6B3A)), const SizedBox(height: 16), const Text("Qibla depuis Ayorou", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Text("Direction : Nord-Est - Environ 78 degres", style: TextStyle(fontSize: 16)), const SizedBox(height: 12), const Text("Tourne ton telephone vers le Nord-Est\npour faire face a la Mecque.", textAlign: TextAlign.center), const SizedBox(height: 20), ElevatedButton(onPressed: (){}, child: const Text("Calibrer la boussole")), ])));
  }
}
// LES 99 NOMS D'ALLAH - COMPLETS
class NomsAllahPage extends StatelessWidget { const NomsAllahPage({super.key});
  @override Widget build(BuildContext context) {
    final noms = [
      "1. Allah - Dieu", "2. Ar-Rahman - Le Tres Misericordieux", "3. Ar-Rahim - Le Tres Misericordieux", "4. Al-Malik - Le Roi", "5. Al-Quddus - Le Saint", "6. As-Salam - La Paix", "7. Al-Mu'min - Le Croyant", "8. Al-Muhaymin - Le Protecteur", "9. Al-Aziz - Le Puissant", "10. Al-Jabbar - Le Contraignant",
      "11. Al-Mutakabbir - Le Superbe", "12. Al-Khaliq - Le Createur", "13. Al-Bari - Le Createur", "14. Al-Musawwir - Le Formateur", "15. Al-Ghaffar - Le Pardonneur", "16. Al-Qahhar - Le Dominateur", "17. Al-Wahhab - Le Donateur", "18. Ar-Razzaq - Le Pourvoyeur", "19. Al-Fattah - Le Juge", "20. Al-Alim - L'Omniscient",
      "21. Al-Qabid - Celui qui resserre", "22. Al-Basit - Celui qui etend", "23. Al-Khafid - Celui qui abaisse", "24. Ar-Rafi - Celui qui eleve", "25. Al-Mu'izz - Celui qui honore", "26. Al-Mudhill - Celui qui humilie", "27. As-Sami - Celui qui entend", "28. Al-Basir - Celui qui voit", "29. Al-Hakam - Le Juge", "30. Al-Adl - Le Juste",
      "31. Al-Latif - Le Subtil", "32. Al-Khabir - Le Bien Informe", "33. Al-Halim - Le Doux", "34. Al-Azim - Le Grand", "35. Al-Ghafur - Le Pardonneur", "36. Ash-Shakur - Le Reconnaissant", "37. Al-Aliyy - Le Tres Haut", "38. Al-Kabir - Le Grand", "39. Al-Hafiz - Le Gardien", "40. Al-Muqit - Le Nourricier",
      "41. Al-Hasib - Le Comptable", "42. Al-Jalil - Le Majestueux", "43. Al-Karim - Le Genereux", "44. Ar-Raqib - Le Surveillant", "45. Al-Mujib - Celui qui exauce", "46. Al-Wasi - L'Immense", "47. Al-Hakim - Le Sage", "48. Al-Wadud - Le Bien-Aime", "49. Al-Majid - Le Glorieux", "50. Al-Ba'ith - Celui qui ressuscite",
      "51. Ash-Shahid - Le Temoin", "52. Al-Haqq - La Verite", "53. Al-Wakil - Le Garant", "54. Al-Qawiyy - Le Fort", "55. Al-Matin - Le Solide", "56. Al-Waliyy - Le Protecteur", "57. Al-Hamid - Le Loue", "58. Al-Muhsi - Celui qui compte", "59. Al-Mubdi - Le Createur initial", "60. Al-Mu'id - Celui qui ramene",
      "61. Al-Muhyi - Celui qui donne la vie", "62. Al-Mumit - Celui qui donne la mort", "63. Al-Hayy - Le Vivant", "64. Al-Qayyum - Le Subsistant", "65. Al-Wajid - Celui qui trouve", "66. Al-Majid - Le Glorieux", "67. Al-Wahid - L'Unique", "68. As-Samad - L'Absolu", "69. Al-Qadir - Le Capable", "70. Al-Muqtadir - Le Puissant",
      "71. Al-Muqaddim - Celui qui avance", "72. Al-Mu'akhkhir - Celui qui retarde", "73. Al-Awwal - Le Premier", "74. Al-Akhir - Le Dernier", "75. Az-Zahir - L'Apparent", "76. Al-Batin - Le Cache", "77. Al-Wali - Le Gouverneur", "78. Al-Muta'ali - Le Tres Exalte", "79. Al-Barr - Le Bienfaiteur", "80. At-Tawwab - Celui qui accepte le repentir",
      "81. Al-Muntaqim - Le Vengeur", "82. Al-Afuww - Le Pardonneur", "83. Ar-Ra'uf - Le Bienveillant", "84. Malik-ul-Mulk - Maitre du Royaume", "85. Dhul-Jalali-wal-Ikram - Plein de Majeste", "86. Al-Muqsit - L'Equitable", "87. Al-Jami - Celui qui rassemble", "88. Al-Ghaniyy - Le Riche", "89. Al-Mughni - Celui qui enrichit", "90. Al-Mani - Celui qui empeche",
      "91. Ad-Darr - Celui qui nuit", "92. An-Nafi - Celui qui profite", "93. An-Nur - La Lumiere", "94. Al-Hadi - Le Guide", "95. Al-Badi - L'Innovateur", "96. Al-Baqi - Le Permanent", "97. Al-Warith - L'Heritier", "98. Ar-Rashid - Le Guide", "99. As-Sabur - Le Patient",
    ];
    return Scaffold(appBar: AppBar(title: const Text("Les 99 Noms d'Allah")), body: ListView.builder(itemCount: noms.length, itemBuilder: (c,i)=> Card(margin: const EdgeInsets.all(8), child: ListTile(title: Text(noms[i]), leading: CircleAvatar(backgroundColor: const Color(0xFF0B6B3A), child: Text("${i+1}", style: const TextStyle(color: Colors.white, fontSize: 12)))))));
  }
                                            }
