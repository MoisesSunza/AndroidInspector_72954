import 'dart:async';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';

class SystemScreen extends StatefulWidget {
  const SystemScreen({super.key});

  @override
  State<SystemScreen> createState() => _SystemScreenState();
}

class _SystemScreenState extends State<SystemScreen> {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  final Battery _battery = Battery();
  
  String _deviceModel = 'Cargando...';
  String _androidVersion = '...';
  String _brand = '...';
  int _batteryLevel = 0;
  BatteryState _batteryState = BatteryState.unknown;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _initInfo();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _updateBattery());
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<void> _initInfo() async {
    var androidInfo = await _deviceInfo.androidInfo;
    if (mounted) {
      setState(() {
        _brand = androidInfo.brand.toUpperCase();
        _deviceModel = androidInfo.model;
        _androidVersion = 'Android ${androidInfo.version.release}\nSDK ${androidInfo.version.sdkInt}';
      });
    }
    _updateBattery();
  }

  Future<void> _updateBattery() async {
    final level = await _battery.batteryLevel;
    final state = await _battery.batteryState;
    if (mounted) {
      setState(() {
        _batteryLevel = level;
        _batteryState = state;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(title: const Text("INFO DEL SISTEMA")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader("DISPOSITIVO ANDROID"),
            _infoCard(Icons.phone_android, "Marca", _brand, accentColor),
            _infoCard(Icons.phonelink_setup, "Modelo", _deviceModel, accentColor),
            _infoCard(Icons.android, "Versión", _androidVersion, accentColor),
            
            const SizedBox(height: 30),
            _sectionHeader("BATERÍA"),
            _batteryCard(accentColor),

            const SizedBox(height: 30),
            _sectionHeader("PANTALLA"),
             _infoCard(Icons.aspect_ratio, "Resolución", 
              "${MediaQuery.of(context).size.width.toInt()} x ${MediaQuery.of(context).size.height.toInt()} px", accentColor),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 5),
      child: Text(text, style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
    );
  }

  Widget _infoCard(IconData icon, String title, String value, Color color) {
    return Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _batteryCard(Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Icon(Icons.battery_full, size: 40, color: color),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$_batteryLevel%", style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
              Text(_batteryState.name.toUpperCase(), style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}