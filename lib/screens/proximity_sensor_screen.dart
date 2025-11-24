import 'package:flutter/material.dart';
import 'package:proximity_sensor/proximity_sensor.dart';
import 'dart:async';

class ProximitySensorScreen extends StatefulWidget {
  const ProximitySensorScreen({super.key});

  @override
  State<ProximitySensorScreen> createState() => _ProximitySensorScreenState();
}

class _ProximitySensorScreenState extends State<ProximitySensorScreen> {
  bool _isNear = false;
  StreamSubscription? _subscription;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _listenSensor();
  }

  void _listenSensor() {
    try {
      // Suscribirse al stream de eventos del sensor
      _subscription = ProximitySensor.events.listen(
        (int event) {
          if (mounted) {
            setState(() {
              _isNear = (event > 0) ? true : false;
              
              _errorMessage = '';
            });
          }
        },
        onError: (e) {
          if (mounted) {
            setState(() {
              _errorMessage = "Sensor no disponible o error de driver.";
            });
          }
        },
        cancelOnError: true,
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = "Error de inicialización: $e";
        });
      }
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Pantalla de error
    if (_errorMessage.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("SENSOR PROXIMIDAD")),
        body: Center(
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  "Tu dispositivo no reporta sensor de proximidad.\n($_errorMessage)",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[400]),
                ),
              )
            ],
          ),
        ),
      );
    }

    //Funcional
    Color statusColor = _isNear ? Colors.red : Colors.green;

    return Scaffold(
      backgroundColor: _isNear ? const Color(0xFF220000) : const Color(0xFF050505),
      appBar: AppBar(title: const Text("SENSOR PROXIMIDAD")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: statusColor, width: 5),
                color: statusColor.withOpacity(0.2),
                boxShadow: [
                  BoxShadow(
                    color: statusColor.withOpacity(0.6),
                    blurRadius: _isNear ? 50 : 20,
                  )
                ]
              ),
              child: Icon(
                _isNear ? Icons.back_hand : Icons.sensors,
                size: 80,
                color: statusColor,
              ),
            ),
            const SizedBox(height: 50),
            Text(
              _isNear ? "¡OBJETO DETECTADO!" : "DESPEJADO",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: statusColor,
                letterSpacing: 2
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Acerca tu mano al auricular (parte superior)",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}