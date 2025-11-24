import 'package:flutter/material.dart';
import 'system_screen.dart';
import 'sensors_menu.dart';
import 'display_menu.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Android Inspector🔎 by Moises Sunza")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.android, size: 80, color: Color.fromARGB(255, 20, 43, 255)),
            const SizedBox(height: 10),
            const Text(
              "DIAGNÓSTICO DE ANDROID",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, letterSpacing: 2),
            ),
            const SizedBox(height: 40),
            
            // Botón 1: Sistema
            _MenuButton(
              icon: Icons.memory,
              text: "INFORMACIÓN DEL SISTEMA",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SystemScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // Botón 2: Sensores
            _MenuButton(
              icon: Icons.sensors,
              text: "PRUEBA DE SENSORES",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SensorsMenuScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // Botón 3: Pantalla
            _MenuButton(
              icon: Icons.touch_app,
              text: "PRUEBA DE PANTALLA",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DisplayMenuScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _MenuButton({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1E1E1E),
        padding: const EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Color.fromARGB(255, 20, 43, 255), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color.fromARGB(255, 20, 43, 255)),
          const SizedBox(width: 15),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white, 
              fontSize: 16, 
              fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
    );
  }
}