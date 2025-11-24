import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class AccelerometerScreen extends StatelessWidget {
  const AccelerometerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final maxDist = size.width / 2 - 60; 
    final mainColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(title: const Text("ACELERÓMETRO")),
      body: StreamBuilder<AccelerometerEvent>(
        stream: SensorsPlatform.instance.accelerometerEvents,
        builder: (context, snapshot) {
          //Pantalla de errores
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 20),
                  const Text(
                    "⚠️ Sensor no disponible", 
                    style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Tu dispositivo no reporta acelerómetro.",
                    style: TextStyle(color: Colors.grey[400]),
                  )
                ],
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
                  Text("Calibrando sensor...", style: TextStyle(color: Colors.grey))
                ],
              )
            );
          }

          //Logica funcional
          double x = snapshot.data!.x;
          double y = snapshot.data!.y;
          double z = snapshot.data!.z;

          double newX = -x * 25;
          double newY = y * 25;
          
          double ballX = 0;
          double ballY = 0;

          // Matemáticas para mantener la burbuja dentro del círculo
          double dist = math.sqrt(newX*newX + newY*newY);
          if (dist > maxDist) {
            double angle = math.atan2(newY, newX);
            ballX = maxDist * math.cos(angle);
            ballY = maxDist * math.sin(angle);
          } else {
            ballX = newX;
            ballY = newY;
          }

          return Stack(
            children: [
              //Líneas guía
              Center(child: Container(height: 1, width: size.width, color: Colors.grey.withOpacity(0.2))),
              Center(child: Container(width: 1, height: size.height, color: Colors.grey.withOpacity(0.2))),
              
              //Marco del nivel
              Center(
                child: Container(
                  width: size.width - 60,
                  height: size.width - 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: mainColor.withOpacity(0.5), width: 2),
                    gradient: RadialGradient(colors: [Colors.transparent, mainColor.withOpacity(0.1)])
                  ),
                ),
              ),
              
              //Burbuja
              Positioned(
                left: centerX + ballX - 25,
                top: centerY + ballY - 25 - kToolbarHeight - 20,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: mainColor,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: mainColor.withOpacity(0.6), blurRadius: 15)]
                  ),
                ),
              ),
              
              Positioned(
                bottom: 30, left: 20, right: 20,
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: mainColor.withOpacity(0.3))
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _valueText("X", x, mainColor),
                      _valueText("Y", y, mainColor),
                      _valueText("Z", z, mainColor),
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }

  Widget _valueText(String axis, double val, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(axis, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(
          val.toStringAsFixed(2), 
          style: const TextStyle(color: Colors.white, fontFamily: 'Courier', fontSize: 16)
        ),
      ],
    );
  }
}