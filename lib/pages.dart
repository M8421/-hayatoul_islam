// Carte Prochaine Prière
Container(
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: AppTheme.green,
    borderRadius: BorderRadius.circular(24),
    image: DecorationImage(
      image: AssetImage('assets/mosque_bg.png'),
      fit: BoxFit.cover, opacity: 0.15,
    ),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Prochaine prière', style: TextStyle(color: Colors.white70)),
      Text('Maghrib', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Row(children: [
        Icon(Icons.access_time, color: AppTheme.gold),
        SizedBox(width: 6),
        Text('Dans 02:14:36', style: TextStyle(color: Colors.white)),
      ]),
    ],
  ),
),

// Heures de prière - 5 cartes modernes
Row(
  children: [
    prayerCard('Fajr','04:12', false),
    prayerCard('Dhuhr','13:38', false),
    prayerCard('Asr','17:52', false),
    prayerCard('Maghrib','21:42', true), // en cours = vert
    prayerCard('Isha','23:15', false),
  ],
),

// Accès rapide - mosaïque moderne
GridView.count(
  crossAxisCount: 3,
  shrinkWrap: true,
  physics: NeverScrollableScrollPhysics(),
  children: [
    menuCard('Coran', Icons.book, 'Lire & écouter'),
    menuCard('Hadith', Icons.menu_book, 'Paroles du Prophète'),
    menuCard('Qibla', Icons.explore, 'Direction Kaaba'),
    menuCard('Invocations', Icons.favorite, 'Duas & Adhkar'),
    menuCard('Calendrier', Icons.calendar_month, 'Dates & fêtes'),
    menuCard('Fiqh', Icons.balance, 'Règles & avis'),
  ],
),
