import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/cart_service.dart'; // Import service Anda

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeAppAndNavigate(); // Panggil fungsi baru ini
  }

  // Fungsi baru untuk memuat data dan menentukan navigasi
  Future<void> _initializeAppAndNavigate() async {
    // Pindahkan semua logika dari main.dart ke sini
    WidgetsFlutterBinding.ensureInitialized();
    await CartService().loadCart(); // Muat data keranjang
    final prefs = await SharedPreferences.getInstance();
    final String? userEmail = prefs.getString('current_user_email');

    // Beri jeda tambahan agar animasi loading terlihat (opsional, sesuaikan durasi)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Tentukan halaman tujuan berdasarkan status login
    if (userEmail != null) {
      // Jika sudah login, pergi ke home
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Jika belum, pergi ke login
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tampilan UI Anda TIDAK SAYA UBAH SAMA SEKALI
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/bg_pattern.png',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/logo_sepatu.png',
                  width: 120,
                  height: 120,
                ),
                const SizedBox(height: 32),
                LoadingAnimationWidget.staggeredDotsWave(
                  color: Colors.white,
                  size: 60,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}