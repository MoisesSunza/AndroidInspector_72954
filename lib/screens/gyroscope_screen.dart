import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class GyroscopeScreen extends StatelessWidget {
  const GyroscopeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mainColor = Colors.orange;

    return Scaffold(
      appBar: AppBar(title: const Text("GIROSCOPIO")),
      body: StreamBuilder<GyroscopeEvent>(
        stream: SensorsPlatform.instance.gyroscopeEvents,
        builder: (context, snapshot) {
          //Pantalla de error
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
                    "Tu dispositivo no reporta giroscopio.",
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

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Rota el teléfono para ver el efecto",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 50),
              
              //Visualizacion
              Center(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateX(x)
                    ..rotateY(y)
                    ..rotateZ(z),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: mainColor.withOpacity(0.2),
                      border: Border.all(color: mainColor, width: 4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(color: mainColor.withOpacity(0.5), blurRadius: 30, spreadRadius: 5)
                      ]
                    ),
                    child: const Icon(Icons.threed_rotation, size: 60, color: Colors.white),
                  ),
                ),
              ),
              
              const SizedBox(height: 80),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _dataCard("EJE X", x, Colors.red),
                  _dataCard("EJE Y", y, Colors.green),
                  _dataCard("EJE Z", z, Colors.blue),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _dataCard(String title, double value, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.5)),
          ),
          child: Text(
            value.toStringAsFixed(2),
            style: const TextStyle(
              fontFamily: 'Courier', 
              color: Colors.white,
              fontSize: 16
            ),
          ),
        ),
      ],
    );
  }
}