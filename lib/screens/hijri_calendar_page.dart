import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';

class HijriCalendarPage extends StatelessWidget {
  const HijriCalendarPage({super.key});

  final List<String> months = const [
    "Muharram", "Safar", "Rabi' al-awwal", "Rabi' al-thani",
    "Jumada al-awwal", "Jumada al-thani", "Rajab", "Sha'ban",
    "Ramadan", "Shawwal", "Dhul-Qi'dah", "Dhul-Hijjah",
  ];

  @override
  Widget build(BuildContext context) {
    final today = HijriCalendar.now();
    final todayText = "${today.hDay} ${months[today.hMonth - 1]} ${today.hYear}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calendrier Hijri"),
        backgroundColor: const Color(0xFF0B6B3A),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFE8F5E9),
            child: Column(
              children: [
                const Text("Aujourd'hui", style: TextStyle(fontSize: 14)),
                Text(todayText, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                final isCurrentMonth = (index + 1) == today.hMonth;
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HijriMonthDetailPage(
                          monthIndex: index + 1,
                          monthName: months[index],
                          year: today.hYear,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isCurrentMonth ? const Color(0xFF0B6B3A) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF0B6B3A)),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(months[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isCurrentMonth ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("Mois ${index + 1}",
                            style: TextStyle(color: isCurrentMonth ? Colors.white70 : Colors.grey),
                          ),
                          if (isCurrentMonth)
                            const Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Text("● Mois actuel", style: TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class HijriMonthDetailPage extends StatelessWidget {
  final int monthIndex;
  final String monthName;
  final int year;
  const HijriMonthDetailPage({super.key, required this.monthIndex, required this.monthName, required this.year});

  @override
  Widget build(BuildContext context) {
    final today = HijriCalendar.now();
    final isThisMonth = today.hMonth == monthIndex && today.hYear == year;
    // La plupart des mois hijri font 29 ou 30 jours, on met 30 pour afficher tout
    final daysInMonth = 30;

    return Scaffold(
      appBar: AppBar(
        title: Text("$monthName $year"),
        backgroundColor: const Color(0xFF0B6B3A),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: daysInMonth,
        itemBuilder: (context, index) {
          final day = index + 1;
          final isToday = isThisMonth && day == today.hDay;
          return Container(
            decoration: BoxDecoration(
              color: isToday ? const Color(0xFF0B6B3A) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: isToday ? const Color(0xFF0B6B3A) : Colors.grey.shade300),
            ),
            child: Center(
              child: Text("$day",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isToday ? Colors.white : Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
