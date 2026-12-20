import "package:flutter/material.dart";
import "package:share_plus/share_plus.dart";
import "azan_service.dart";
import "services/notification_service.dart";
import "chat_page.dart";
import "pages.dart";
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await FirebaseInit.init();
  } catch (_) {}
  try {
    await initAzanService();
  } catch (_) {}
  try {
    await NotificationService.init();
    await NotificationService.planifierNotifications();
  } catch (_) {}
  runApp(const MyApp());
}

// Petit helper si Firebase n'est pas configure dans azan_service
class FirebaseInit {
  static Future<void> init() async {}
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hayatoul Islam",
      theme: ThemeData(
        primaryColor: const Color(0xFF0B6B3A),
        scaffoldBackgroundColor: const Color(0xFFF7F3E8),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B6B3A),
          foregroundColor: Colors.white,
        ),
      ),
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
  finalfinal List<Widget> pages = const [
  HomePage(),
  MoisPage(),
  HadithsPage(),
  CoursPage(),
  QuranPage(),
  PrierePage(),
  ChatPage(),
  QiblaPage(),
];    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0B6B3A),
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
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
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset("assets/cover_niger.jpg",
                  width: double.infinity, height: 200, fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                      height: 200,
                      color: const Color(0xFF0B6B3A),
                      child: const Center(
                          child: Icon(Icons.mosque,
                              size: 60, color: Colors.white)))),
            ),
            const SizedBox(height: 16),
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
              ),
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
                leading: const Icon(Icons.explore,
                    color: Color(0xFF0B6B3A)),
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
                leading: const Icon(Icons.calendar_month,
                    color: Color(0xFF0B6B3A)),
                title: const Text("Voir les 12 Mois Hijri"),
                subtitle: const Text("Mouharram, Safar, Rabi... Ramadan"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => MoisPage()));
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.menu_book,
                    color: Color(0xFF0B6B3A)),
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
                leading: const Icon(Icons.volume_up,
                    color: Color(0xFF0B6B3A)),
                title: const Text("Heures de Priere"),
                subtitle: const Text("Modifiables - Niger + Pays Musulmans"),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => PrierePage()));
                },
              ),
            ),
             ),
      ],
    ),
  ),
);
}
}
