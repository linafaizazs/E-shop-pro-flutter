import 'package:flutter/material.dart';
// Pastikan nama package 'ecommerce_6' sesuai dengan yang ada di pubspec.yaml kamu
import 'package:ecommerce_6/screens/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Shop Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Mengatur skema warna utama aplikasi
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue[400]!,
          primary: Colors.blue[400],
          surface: Colors.white,
        ),

        // Tema AppBar Global agar semua screen seragam
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black, // Warna teks & icon di AppBar
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Tema Button Global agar semua tombol ElevatedButton terlihat modern
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.blue[400],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // Background scaffold global
        scaffoldBackgroundColor: Colors.white,
      ),

      // Dimulai dari WelcomeScreen tanpa 'const' karena mengandung widget dinamis
      home: WelcomeScreen(),
    );
  }
}
