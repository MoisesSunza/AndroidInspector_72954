import 'package:flutter/material.dart';
import 'accelerometer_screen.dart';
import 'gyroscope_screen.dart';
import 'magnetometer_screen.dart';
import 'proximity_sensor_screen.dart';

class SensorsMenuScreen extends StatelessWidget {
  const SensorsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SENSORES DISPONIBLES")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Seleccione un sensor para ver los datos en tiempo real.",
            style: TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          //Acelerometro
          _SensorTile(
            title: "Acelerómetro (Nivel)",
            subtitle: "Detecta inclinación X, Y, Z",
            icon: Icons.explore,
            isActive: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AccelerometerScreen()),
              );
            },
          ),

          // Giroscopio
          _SensorTile(
            title: "Giroscopio",
            subtitle: "Detecta rotación",
            icon: Icons.loop,
            isActive: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GyroscopeScreen()),
              );
            },
          ),

          //Magnetometro
          _SensorTile(
            title: "Magnetometro",
            subtitle: "Detecta campos magneticos",
            icon: Icons.compass_calibration,
            isActive: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MagnetometerScreen()),
              );
            },
          ),

          //Sensor de proximidad
          _SensorTile(
            title: "Sensor de Proximidad",
            subtitle: "Detecta cercania al auricular",
            icon: Icons.do_not_touch,
            isActive: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProximitySensorScreen()),
              );
            },
          ),

          //Mas sensores
          _SensorTile(
            title: "Mas sensores proximamente",
            subtitle: "",
            icon: Icons.do_not_touch,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProximitySensorScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SensorTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool isActive;

  const _SensorTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final mainColor = Theme.of(context).primaryColor;
    
    return Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, color: isActive ? mainColor : Colors.grey),
        title: Text(title, style: TextStyle(color: isActive ? Colors.white : Colors.grey)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white38)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: isActive ? mainColor : Colors.grey),
        onTap: isActive ? onTap : null,
      ),
    );
  }
}