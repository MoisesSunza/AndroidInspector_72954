import 'package:flutter/material.dart';

class DisplayTestMenu extends StatelessWidget {
  const DisplayTestMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DISPLAY DIAGNOSTIC"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Toque un color para verificar píxeles muertos. Toque la pantalla para volver.", 
              textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _testButton(context, Colors.red, "ROJO"),
                  _testButton(context, Colors.green, "VERDE"),
                  _testButton(context, Colors.blue, "AZUL"),
                  _testButton(context, Colors.white, "BLANCO"),
                  _testButton(context, Colors.black, "NEGRO (OLED)"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _testButton(BuildContext context, Color color, String label) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => FullScreenColor(color: color)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.white24, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(label, 
            style: TextStyle(
              color: color == Colors.white ? Colors.black : Colors.white, 
              fontWeight: FontWeight.bold
            )
          ),
        ),
      ),
    );
  }
}

class FullScreenColor extends StatelessWidget {
  final Color color;
  const FullScreenColor({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      body: InkWell(
        onTap: () => Navigator.pop(context),
        child: const SizedBox.expand(),
      ),
    );
  }
}