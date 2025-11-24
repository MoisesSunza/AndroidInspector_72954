import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/main_menu_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Bloqueamos la orientación a vertical
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const DroidDoctorApp());
}

class DroidDoctorApp extends StatelessWidget {
  const DroidDoctorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Android Inspector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050505),
        primaryColor: const Color.fromARGB(255, 20, 43, 255),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0A0A),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white, 
            fontSize: 20, 
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5
          )
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color.fromARGB(255, 20, 43, 255),
          secondary: Colors.white,
          surface: Color(0xFF121212),
        ),
        fontFamily: 'sans-serif',
      ),
      home: const MainMenuScreen(),
    );
  }
}