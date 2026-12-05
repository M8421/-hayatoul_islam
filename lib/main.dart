import 'package:flutter/material.dart';
import 'data/hadith_data.dart';

void main() {
  runApp(const HayatoulIslamApp());
}

class HayatoulIslamApp extends StatelessWidget {
  const HayatoulIslamApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hayatoul Islam',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hayatoul Islam'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: _index == 0 ? _buildHadiths() : _buildCours(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Hadiths'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Cours'),
        ],
      ),
    );
  }

  Widget _buildHadiths() {
    return ListView.builder(
      itemCount: hadiths.length,
      itemBuilder: (context, i) {
        final h = hadiths[i];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text(h.titre, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${h.texte}\n\nSource: ${h.source}'),
            isThreeLine: true,
          ),
        );
      },
    );
  }

  Widget _buildCours() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Text('Cours à venir : Prière, Ablutions, Jeûne...', textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
      ),
    );
  }
}