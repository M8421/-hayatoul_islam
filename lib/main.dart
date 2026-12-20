import "package:flutter/material.dart";
import "package:firebase_core/firebase_core.dart";
import "pages.dart";
import "chat_page.dart";
import "azan_service.dart";
import "services/notification_service.dart";
import "quibla_page.dart";
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (_) {}
  try {
    await NotificationService.init();
  } catch (_) {}
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Hayatoul Islam",
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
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
  final List<Widget> pages = [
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
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Mois"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Hadiths"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Cours"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Quran"),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: "Priere"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Qibla"),
        ],
      ),
    );
  }
}
