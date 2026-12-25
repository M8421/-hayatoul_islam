import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

Map<String, String> heuresPriere = {
  "Fajr": "05:20",
  "Dhuhr": "13:10",
  "Asr": "16:05",
  "Maghrib": "18:40",
  "Isha": "19:50",
};

Future<void> initAzanService() async {
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'hayatoul_azan',
    'Hayatoul Islam - Azan',
    description: 'Reste actif pour l Azan',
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

    String prochaine = "Fajr";
    String heureProchaine = heuresPriere["Fajr"]!;
    for (var e in heuresPriere.entries) {
      if (e.value.compareTo(heureActuelle) > 0) {
        prochaine = e.key;
        heureProchaine = e.value;
        break;
      }
    }

    if (service is AndroidServiceInstance) {
      service.setForegroundNotificationInfo(
        title: "Hayatoul Islam est actif",
        content: "Prochaine priere : $prochaine - $heureProchaine",
      );
    }

    // Widget enlevé pour l'instant, on garde juste l'Azan et la notification
    final hijri = HijriCalendar.fromDate(now);
    final dateGreg = DateFormat('dd MMMM yyyy').format(now);
    final dateHijri = "${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear}";
    // ignore: unused_local_variable
    final _info = "$dateGreg - $dateHijri - $prochaine $heureProchaine";

    if (heuresPriere.containsValue(heureActuelle)) {
      try {
        await player.play(AssetSource("azan.mp3"));
      } catch (_) {}
    }
  });
}
