import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import "quibla_page.dart";
class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});
  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  double _qiblaBearing = 0;

  @override
  void initState() {
    super.initState();
    _getQibla();
  }

  Future<void> _getQibla() async {
    // Position de Niamey par défaut si pas de GPS
    double lat = 13.5126;
    double lng = 2.1125;
    try {
      bool service = await Geolocator.isLocationServiceEnabled();
      if (service) {
        LocationPermission perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) {
          perm = await Geolocator.requestPermission();
        }
        if (perm != LocationPermission.denied &&
            perm != LocationPermission.deniedForever) {
          Position pos = await Geolocator.getCurrentPosition();
          lat = pos.latitude;
          lng = pos.longitude;
        }
      }
    } catch (_) {}
    // Kaaba : 21.422487, 39.826206
    double kaabaLat = 21.422487 * math.pi / 180;
    double kaabaLng = 39.826206 * math.pi / 180;
    double userLat = lat * math.pi / 180;
    double userLng = lng * math.pi / 180;
    double dLng = kaabaLng - userLng;
    double y = math.sin(dLng);
    double x = math.cos(userLat) * math.tan(kaabaLat) -
        math.sin(userLat) * math.cos(dLng);
    double bearing = math.atan2(y, x) * 180 / math.pi;
    setState(() {
      _qiblaBearing = (bearing + 360) % 360;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Boussole Qibla')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Direction Qibla : ${_qiblaBearing.toStringAsFixed(0)}°',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            StreamBuilder<CompassEvent>(
              stream: FlutterCompass.events,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }
                double heading = snapshot.data!.heading ?? 0;
                double angle = (_qiblaBearing - heading) * math.pi / 180;
                return Transform.rotate(
                  angle: angle,
                  child: const Icon(Icons.navigation, size: 180, color: Colors.green),
                );
              },
            ),
            const SizedBox(height: 20),
            const Text('Tournez le téléphone jusqu’à ce que la flèche soit en haut',
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
