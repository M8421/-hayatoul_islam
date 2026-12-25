import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/logo_hayatoul.png', height: 40, width: 40, fit: BoxFit.cover),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('HAYATOUL ISLAM', style: TextStyle(color: Color(0xFF0B4D3A), fontWeight: FontWeight.bold, fontSize: 17)),
                Text('Bienvenue - Ayorou', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Color(0xFF0B4D3A))),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined, color: Color(0xFF0B4D3A))),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARTE PROCHAINE PRIERE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0B4D3A),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Prochaine prière', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 4),
                  const Text('Maghrib', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Row(
                    children: const [
                      Icon(Icons.access_time, color: Color(0xFFC9A227), size: 18),
                      SizedBox(width: 6),
                      Text('Dans 02:14:36', style: TextStyle(color: Colors.white)),
                      Spacer(),
                      Text('21:42', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // HEURES DE PRIERE
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _prayerCard('Fajr', '04:12', false),
                  _prayerCard('Dhuhr', '13:38', false),
                  _prayerCard('Asr', '17:52', false),
                  _prayerCard('Maghrib', '21:42', true),
                  _prayerCard('Isha', '23:15', false),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Accès rapide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
            const SizedBox(height: 12),
            // MOSAIQUE - TOUT EST LA
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _menuCard(Icons.book, 'Coran', 'Lire & écouter', '/coran'),
                _menuCard(Icons.menu_book, 'Hadith', 'Paroles du Prophète', '/hadith'),
                _menuCard(Icons.explore, 'Qibla', 'Direction Kaaba', '/qibla'),
                _menuCard(Icons.favorite, 'Invocations', 'Duas & Adhkar', '/invocations'),
                _menuCard(Icons.calendar_month, 'Calendrier', 'Dates & fêtes', '/calendrier'),
                _menuCard(Icons.balance, 'Fiqh', 'Règles & avis', '/fiqh'),
                _menuCard(Icons.school, 'Tajwid', 'Apprendre Coran', '/tajwid'),
                _menuCard(Icons.mosque, 'Mosquées', 'Près de moi', '/mosquees'),
                _menuCard(Icons.format_list_numbered, 'Compteur', 'Tasbih', '/compteur'),
              ],
            ),
            const SizedBox(height: 20),
            // HADITH DU JOUR - NE PAS EFFACER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFE6F2ED), borderRadius: BorderRadius.circular(20)),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hadith du jour', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0B4D3A))),
                  SizedBox(height: 8),
                  Text('Les actes ne valent que par leurs intentions...', style: TextStyle(fontSize: 14)),
                  SizedBox(height: 4),
                  Text('Bukhari & Muslim', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF0B4D3A),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Coran'),
          BottomNavigationBarItem(icon: Icon(Icons.mosque), label: 'Prière'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Hadith'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _prayerCard(String name, String time, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF0B4D3A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(name, style: TextStyle(color: active ? Colors.white70 : Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(time, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _menuCard(IconData icon, String title, String subtitle, String route) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: Color(0xFFE6F2ED), shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFF0B4D3A)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
