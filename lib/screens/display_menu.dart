import 'package:flutter/material.dart';
import 'touch_test_screen.dart';

class DisplayMenuScreen extends StatelessWidget {
  const DisplayMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PRUEBA DE PANTALLA")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Toque un color para verificar píxeles muertos en pantalla completa.\nToque la pantalla para regresar.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  _colorButton(context, Colors.red, "ROJO"),
                  _colorButton(context, Colors.green, "VERDE"),
                  _colorButton(context, Colors.blue, "AZUL"),
                  _colorButton(context, Colors.white, "BLANCO"),
                  _colorButton(context, Colors.black, "NEGRO (OLED)"),
                  InkWell(
                    onTap: () {
                      // Navegamos a la pantalla de dibujo (TouchTestScreen)
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const TouchTestScreen())
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E), // Fondo oscuro para diferenciarlo
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Theme.of(context).primaryColor, width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.gesture, size: 40, color: Theme.of(context).primaryColor),
                          const SizedBox(height: 10),
                          const Text(
                            "PRUEBA TÁCTIL",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorButton(BuildContext context, Color color, String label) {
    bool isWhite = color == Colors.white;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => _FullScreenColor(color: color)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white24, width: 1),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isWhite ? Colors.black : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class _FullScreenColor extends StatelessWidget {
  final Color color;
  const _FullScreenColor({required this.color});

  @override
  Widget build(BuildContext context) {
    // Ocultamos la barra de estado para ver toda la pantalla
    return Scaffold(
      backgroundColor: color,
      body: InkWell(
        onTap: () => Navigator.pop(context),
        child: const SizedBox.expand(),
      ),
    );
  }
}
