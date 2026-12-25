import "package:flutter/material.dart";
import "pages.dart";
import "azan_service.dart";
import "services/notification_service.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await NotificationService.init();
    await AzanService.init();
  } catch (_) {}
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hayatoul Islam",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF8F9F8),
        useMaterial3: true,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white, elevation: 0),
      ),
      home: const HomePage(), // <-- JUSTE L'ACCUEIL, PLUS DE DEFILEMENT
    );
  }
}
