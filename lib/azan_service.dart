import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:home_widget/home_widget.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

// Heures par défaut Ayorou - on les relira à tes heures plus tard
Map<String, String> heuresPriere = {
  "Fajr": "05:12",
  "Dhuhr": "12:45",
  "Asr": "15:45",
  "Maghrib": "18:30",
  "Isha": "19:45",
};

Future<void> initAzanService() async {
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'hayatoul_azan',
    'Hayatoul Islam - Azan',
    description: 'Reste actif pour l Azan et le Widget',
    importance: Importance.low,
  );

  final notif = FlutterLocalNotificationsPlugin();
  await notif.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStartAzanService,
      autoStart: true,
      isForegroundMode: true,
      notificationId: 888,
      initialNotificationTitle: 'Hayatoul Islam est actif',
      initialNotificationContent: 'Prochaine priere : en calcul...',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(autoStart: true, onForeground: onStartAzanService, onBackground: onBackgroundIos),
  );
}

@pragma('vm:entry-point')
Future<bool> onBackgroundIos(ServiceInstance service) async => true;

@pragma('vm:entry-point')
void onStartAzanService(ServiceInstance service) async {
  final player = AudioPlayer();
  Timer.periodic(const Duration(seconds: 30), (timer) async {
    final now = DateTime.now();
    final heureActuelle = DateFormat('HH:mm').format(now);

    // 1. Calcul prochaine priere
    String prochaine = "Fajr";
    String heureProchaine = heuresPriere["Fajr"]!;
    for (var e in heuresPriere.entries) {
      if (e.value.compareTo(heureActuelle) > 0) {
        prochaine = e.key;
        heureProchaine = e.value;
        break;
      }
    }

    // 2. Mettre a jour la notification permanente
    service.setForegroundNotificationInfo(
      title: "Hayatoul Islam est actif",
      content: "Prochaine priere : $prochaine - $heureProchaine",
    );

    // 3. Mettre a jour le Widget ecran d'accueil Hijri + Gregorien
    final hijri = HijriCalendar.fromDate(now);
    final dateGreg = DateFormat('EEEE dd MMMM yyyy', 'fr').format(now);
    // Si tu veux en francais simple, on laisse le format anglais pour le moment
    await HomeWidget.saveWidgetData<String>('date_greg', DateFormat('dd MMMM yyyy').format(now));
    await HomeWidget.saveWidgetData<String>('date_hijri', "${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear}");
    await HomeWidget.saveWidgetData<String>('prochaine_priere', "$prochaine - $heureProchaine");
    await HomeWidget.updateWidget(
      name: 'HayatoulWidgetProvider',
      androidName: 'HayatoulWidgetProvider',
    );

    // 4. Si c'est l'heure d'une priere -> jouer Azan
    if (heuresPriere.containsValue(heureActuelle)) {
      try {
        await player.play(AssetSource("azan.mp3"));
      } catch (_) {}
    }
  });
}
