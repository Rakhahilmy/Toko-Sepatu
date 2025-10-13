import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String errorMessage = '';
  bool _obscurePassword = true;

  // === FUNGSI LOGIN DIPERBAIKI ===
  void _login() async {
    setState(() { errorMessage = ''; });

    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      
      // 1. Ambil daftar pengguna yang sudah terdaftar
      final String? usersString = prefs.getString('registered_users');
      if (usersString == null) {
        setState(() { errorMessage = 'Belum ada akun terdaftar. Silakan Register.'; });
        return;
      }
      List<dynamic> users = jsonDecode(usersString);

      // 2. Cari pengguna dengan email DAN password yang cocok
      var foundUser = users.firstWhere(
        (user) => user['email'] == emailController.text && user['password'] == passwordController.text,
        orElse: () => null, // Kembalikan null jika tidak ada yang cocok
      );

      if (foundUser != null) {
        // 3. JIKA BERHASIL: Simpan sesi pengguna dan pindah ke halaman home
        await prefs.setString('current_user_email', emailController.text);
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        // 4. JIKA GAGAL: Tampilkan pesan error
        setState(() {
          errorMessage = 'Email atau password salah!';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tampilan UI Anda TIDAK ADA YANG DIUBAH, hanya logika di atas
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/bg_pattern.png',
            fit: BoxFit.cover,
          ),
          Center(
            child: SingleChildScrollView(
              child: SizedBox(
                width: 350,
                child: Card(
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(28.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 38,
                            child: Lottie.asset(
                              'assets/logo_animation.json',
                              width: 64,
                              height: 64,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'HYPEbeast',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: emailController,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.email, color: Color.fromARGB(255, 18, 18, 18)),
                              labelText: 'Email',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty || !value.contains('@')) {
                                return 'Masukkan email yang valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.lock, color: Color.fromARGB(255, 11, 11, 11)),
                              labelText: 'Password',
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: const Color.fromARGB(255, 0, 0, 0),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                            obscureText: _obscurePassword,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password wajib diisi';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 22),
                          if (errorMessage.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: Text(
                                errorMessage,
                                style: const TextStyle(color: Colors.red),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 8, 8, 8),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: _login,
                              child: const Text(
                                'Login',
                                style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/register');
                            },
                            child: const Text(
                              'Register',
                              style: TextStyle(
                                color: Color.fromARGB(255, 9, 9, 9),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}