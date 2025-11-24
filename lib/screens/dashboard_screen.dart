import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  final Battery _battery = Battery();
  
  String _deviceModel = 'Cargando...';
  String _androidVersion = '...';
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
    if (Platform.isAndroid) {
      var androidInfo = await _deviceInfo.androidInfo;
      if (mounted) {
        setState(() {
          _deviceModel = '${androidInfo.manufacturer} ${androidInfo.model}';
          _androidVersion = 'Android ${androidInfo.version.release}';
        });
      }
    } else if (Platform.isIOS) {
       var iosInfo = await _deviceInfo.iosInfo;
       if (mounted) {
         setState(() {
           _deviceModel = iosInfo.name;
           _androidVersion = '${iosInfo.systemName} ${iosInfo.systemVersion}';
         });
       }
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
    return Scaffold(
      appBar: AppBar(title: const Text("SYSTEM STATUS"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("DISPOSITIVO"),
            _buildInfoCard(Icons.phone_android, "Modelo", _deviceModel.toUpperCase()),
            _buildInfoCard(Icons.android, "Sistema", _androidVersion),
            
            const SizedBox(height: 30),
            _buildSectionTitle("ENERGÍA"),
            _buildBatteryCard(),

            const SizedBox(height: 30),
            _buildSectionTitle("RESOLUCIÓN"),
            _buildInfoCard(Icons.aspect_ratio, "Pantalla", 
              "${MediaQuery.of(context).size.width.toInt()} x ${MediaQuery.of(context).size.height.toInt()} px"),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 5),
      child: Text(
        title,
        style: const TextStyle(color: Color.fromARGB(255, 20, 43, 255), fontWeight: FontWeight.bold, letterSpacing: 2),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.white70),
        title: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        subtitle: Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildBatteryCard() {
    Color batteryColor = _batteryLevel > 20 ? Color.fromARGB(255, 20, 43, 255) : Colors.red;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: batteryColor.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("NIVEL: $_batteryLevel%", style: TextStyle(color: batteryColor, fontSize: 24, fontWeight: FontWeight.bold)),
              Text("ESTADO: ${_batteryState.name.toUpperCase()}", style: const TextStyle(color: Colors.grey)),
            ],
          ),
          Icon(
            _batteryState == BatteryState.charging ? Icons.battery_charging_full : Icons.battery_full,
            size: 40,
            color: batteryColor,
          )
        ],
      ),
    );
  }
}