import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:math' as math;

class MagnetometerScreen extends StatelessWidget {
  const MagnetometerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MAGNETÓMETRO")),
      body: StreamBuilder<MagnetometerEvent>(
        stream: SensorsPlatform.instance.magnetometerEvents,
        builder: (context, snapshot) {
          //Pantalla de error
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "⚠️ Sensor Magnetómetro no detectado",
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          }

          //Pantalla de carga
          if (!snapshot.hasData) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text("Buscando sensor...", style: TextStyle(color: Colors.grey))
                ],
              )
            );
          }

          //Logica funcional
          double x = snapshot.data!.x;
          double y = snapshot.data!.y;
          double z = snapshot.data!.z;
          double magnitude = math.sqrt(x*x + y*y + z*z);

          bool metalDetected = magnitude > 80; 

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: metalDetected ? Colors.red.withOpacity(0.2) : Colors.blue.withOpacity(0.1),
                  border: Border.all(
                    color: metalDetected ? Colors.red : Colors.blue, 
                    width: metalDetected ? 8 : 3
                  ),
                  boxShadow: [
                    if (metalDetected)
                      BoxShadow(color: Colors.red.withOpacity(0.6), blurRadius: 50, spreadRadius: 10)
                  ]
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      metalDetected ? Icons.warning_amber_rounded : Icons.explore,
                      size: 60,
                      color: metalDetected ? Colors.red : Colors.blue,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${magnitude.toStringAsFixed(0)} µT",
                      style: const TextStyle(
                        fontSize: 32, 
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 50),
              
              Text(
                metalDetected ? "¡INTERFERENCIA ALTA!" : "Campo Magnético Normal",
                style: TextStyle(
                  color: metalDetected ? Colors.red : Colors.grey,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5
                ),
              ),
              
              const SizedBox(height: 10),
              const Text(
                "Acerca un imán o metal para probar",
                style: TextStyle(color: Colors.white30),
              ),

              const SizedBox(height: 50),
              
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _dataColumn("EJE X", x),
                    _verticalDivider(),
                    _dataColumn("EJE Y", y),
                    _verticalDivider(),
                    _dataColumn("EJE Z", z),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _dataColumn(String axis, double val) {
    return Column(
      children: [
        Text(axis, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Text(
          val.toStringAsFixed(1), 
          style: const TextStyle(color: Colors.white, fontFamily: 'Courier', fontSize: 16)
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.white24,
    );
  }
}