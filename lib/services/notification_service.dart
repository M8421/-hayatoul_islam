import 'package:adhan/adhan.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static final List<String> hadiths = [
    "La première chose sur laquelle le serviteur sera jugé, c'est la prière.",
    "La pureté est la moitié de la foi.",
    "La prière en groupe dépasse la prière seul de 27 degrés.",
    "Celui qui jeûne Ramadan avec foi, ses péchés passés lui sont pardonnés.",
    "Prenez le Sahour, car dans le Sahour il y a une bénédiction.",
  ];

  static Future<void> init() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Niamey'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);

    // Demande la permission sur Android 13+
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static PrayerTimes _getPrieres() {
    final coords = Coordinates(13.5126, 2.1098); // Niamey
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.shafi;
    return PrayerTimes.today(coords, params);
  }

  static Future<void> planifierNotifications() async {
    await _plugin.cancelAll();
    final p = _getPrieres();
    final now = DateTime.now();
    final jour = now.day;

    final prieres = {
      'Fajr': p.fajr,
      'Dhuhr': p.dhuhr,
      'Asr': p.asr,
      'Maghrib': p.maghrib,
      'Isha': p.isha,
    };

    int id = 0;
    prieres.forEach((nom, heure) {
      final rappel = heure.subtract(const Duration(minutes: 10));
      if (rappel.isAfter(now)) {
        final hadith = hadiths[(jour + id) % hadiths.length];
        _planifier(id, nom, rappel, hadith);
        id++;
      }
    });
  }

  static Future<void> _planifier(int id, String nom, DateTime heure, String hadith) async {
    await _plugin.zonedSchedule(
      id,
      '$nom dans 10 minutes',
      hadith,
      tz.TZDateTime.from(heure, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'priere_channel',
          'Heures de prière',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}
