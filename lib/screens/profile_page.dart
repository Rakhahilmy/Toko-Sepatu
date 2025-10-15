import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Ganti dengan halaman login Anda jika sudah ada
// import 'login_page.dart'; 

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _userEmail = 'Memuat...';
  String _userName = 'Pengguna';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('current_user_email') ?? 'Tamu';
    setState(() {
      _userEmail = email;
      // Ambil nama dari bagian sebelum '@' di email sebagai placeholder
      if (email != 'Tamu' && email.contains('@')) {
        _userName = email.split('@').first;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Profil', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        children: [
          // Bagian Info Pengguna
          _buildUserInfo(),
          const SizedBox(height: 30),

          // Bagian Menu
          _buildProfileMenu(
            icon: Icons.receipt_long_outlined,
            text: 'Riwayat Pesanan',
            onTap: () { /* Navigasi ke halaman riwayat pesanan */ },
          ),
          _buildProfileMenu(
            icon: Icons.location_on_outlined,
            text: 'Alamat Pengiriman',
            onTap: () { /* Navigasi ke halaman alamat */ },
          ),
          _buildProfileMenu(
            icon: Icons.local_offer_outlined,
            text: 'Voucherku',
            onTap: () { /* Navigasi ke halaman voucher */ },
          ),
          _buildProfileMenu(
            icon: Icons.favorite_border,
            text: 'Wishlist',
            onTap: () { /* Navigasi ke halaman wishlist */ },
          ),
          _buildProfileMenu(
            icon: Icons.settings_outlined,
            text: 'Pengaturan Akun',
            onTap: () { /* Navigasi ke halaman pengaturan */ },
          ),
          _buildProfileMenu(
            icon: Icons.help_outline,
            text: 'Pusat Bantuan',
            onTap: () { /* Navigasi ke halaman bantuan */ },
          ),
          
          const SizedBox(height: 20),
          
          // Tombol Logout
          _buildLogoutButton(),
        ],
      ),
    );
  }

  // Widget untuk menampilkan informasi user
  Widget _buildUserInfo() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 35,
          backgroundColor: Color(0xFFE0E0E0),
          child: Icon(Icons.person, size: 40, color: Colors.grey),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _userName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              _userEmail,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        )
      ],
    );
  }

  // Widget template untuk setiap item menu
  Widget _buildProfileMenu({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade800),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
  
  // Widget khusus untuk tombol logout
  Widget _buildLogoutButton() {
    return ListTile(
      leading: const Icon(Icons.logout, color: Colors.red),
      title: const Text('Keluar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500)),
      onTap: () async {
        // Hapus data user dari SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('current_user_email');
        
        // Arahkan kembali ke halaman login
        // Pastikan Anda memiliki halaman login dan sudah meng-import-nya
        // Navigator.of(context).pushAndRemoveUntil(
        //   MaterialPageRoute(builder: (context) => LoginPage()),
        //   (Route<dynamic> route) => false,
        // );
      },
    );
  }
}