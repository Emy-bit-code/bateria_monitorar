import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const BatteryMonitorApp());
}

class BatteryMonitorApp extends StatelessWidget {
  const BatteryMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monitor de Batería',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BatteryHomePage(),
    );
  }
}

class BatteryHomePage extends StatefulWidget {
  const BatteryHomePage({super.key});

  @override
  State<BatteryHomePage> createState() => _BatteryHomePageState();
}

class _BatteryHomePageState extends State<BatteryHomePage> {
  final Battery _battery = Battery();
  int _batteryLevel = 0;

  @override
  void initState() {
    super.initState();
    _monitorBattery();
  }

  void _monitorBattery() async {
    int level = await _battery.batteryLevel;
    setState(() => _batteryLevel = level);

    _battery.onBatteryStateChanged.listen((event) async {
      int newLevel = await _battery.batteryLevel;

      if (newLevel != _batteryLevel) {
        setState(() => _batteryLevel = newLevel);

        if (newLevel <= 20) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("⚠️ Batería baja: $newLevel%"),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        }
      }
    });
  }

  Future<void> _openGithub() async {
    final Uri url = Uri.parse("https://github.com/SEU_USUARIO_AQUI");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('No se pudo abrir $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Monitor de Batería")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Nivel actual de batería:", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text("$_batteryLevel%", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            ElevatedButton(onPressed: _openGithub, child: const Text("Abrir mi GitHub")),
          ],
        ),
      ),
    );
  }
}
