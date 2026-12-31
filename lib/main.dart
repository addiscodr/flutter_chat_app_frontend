import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/screens/camera_screen.dart';
import 'package:flutter_chat_app_frontend/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'OpenSans',

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF075E54),
          primary: const Color(0xFF075E54),
          secondary: const Color(0xFF128C7E),
          surface: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF075E54),
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        scaffoldBackgroundColor: Colors.white,

        iconTheme: const IconThemeData(color: Color(0xFF075E54)),
      ),
      home: const HomeScreen(),
    );
  }
}
