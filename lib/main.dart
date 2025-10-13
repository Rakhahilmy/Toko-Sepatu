import 'package:flutter/material.dart';
import 'screens/splash_screen.dart'; // Path import diperbaiki
import 'screens/home_page.dart';     // Path import diperbaiki
import 'screens/login_page.dart';     // Path import diperbaiki
import 'screens/register_page.dart';   // Path import diperbaiki

void main() {
  // Fungsi main sekarang bersih dan tidak async
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // Constructor sekarang sederhana, tidak butuh isLoggedIn
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HYPEbeast Store',
      // Halaman awal selalu splash screen
      initialRoute: '/splash',
      // Definisikan semua rute
      routes: {
        '/splash': (context) => const SplashScreen(), // Rute untuk splash screen Anda
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}