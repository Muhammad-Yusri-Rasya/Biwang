import 'package:flutter/material.dart';

void main() {
  runApp(const BimungApp());
}

class BimungApp extends StatelessWidget {
  const BimungApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bimung',
      theme: ThemeData(
        primaryColor: const Color(0xFF1B8A44),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// 1. HALAMAN SPLASH SCREEN
// ==========================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return; // <-- Perbaikan 1: Pengecekan mounted sudah ditambahkan di sini
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  } // <-- Ini dia kurung kurawal penutup yang tadi tidak sengaja terhapus!

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4DE57B),
      body: Stack(
        children: [
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                              Image.asset('assets/logo.png', width: 28, height: 28),
                    SizedBox(width: 4),
                    Text(
                      'Bimung',
                      style: TextStyle(
                        color: Color(0xFF1B8A44),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(true),
                const SizedBox(width: 8),
                _buildDot(false),
                const SizedBox(width: 8),
                _buildDot(false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        // Perbaikan 2: withValues gaya baru sudah ditambahkan di sini
        color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
    );
  }
}

// ==========================================
// 2. HALAMAN LOGIN SCREEN
// ==========================================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
               child: Image.asset('assets/logo.png', width: 30, height: 30),
              ),
              const SizedBox(height: 24),
              const Text(
                'Selamat Datang di Bimung',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B8A44)),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bijak Mengatur Uang untuk Masa Depan',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('USERNAME', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                  const SizedBox(height: 8),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Masukkan username Anda',
                      prefixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('PASSWORD', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                      Text('Lupa Password?', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1B8A44))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: '••••••••',
                      prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                      suffixIcon: const Icon(Icons.visibility_off_outlined, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B8A44),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                       MaterialPageRoute(
                       builder: (context) => const DashboardScreen(),
                       ),
                       );
                        },
                  child: const Text('Masuk', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('ATAU', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.g_mobiledata, color: Colors.red, size: 32),
                  label: const Text('Login dengan Google', style: TextStyle(color: Colors.black87)),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('Belum punya akun? ', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  Text('Daftar Sekarang', style: TextStyle(color: Color(0xFF1B8A44), fontSize: 13, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.shield_outlined, size: 14, color: Colors.grey),
                  SizedBox(width: 4),
                  Text('Keamanan Data Terjamin', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ==========================================
// 3. HALAMAN DASHBOARD SCREEN
// ==========================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 248, 248), // Warna background aplikasi (agak putih/krem)
      
      // -- BAGIAN BAWAH: FAB & BOTTOM NAV --
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF1B8A44),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      
      bottomNavigationBar: BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF1B8A44),
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      showSelectedLabels: false,
      items: [ 
        BottomNavigationBarItem(
          icon: const Icon(Icons.home),
          activeIcon: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF69F0AE), // Background hijau muda
              borderRadius: BorderRadius.circular(30), // Membentuk kapsul
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home, color: Color(0xFF1B8A44)), // Ikon hijau tua
                Text(
                  'Beranda',
                  style: TextStyle(
                    color: Color(0xFF1B8A44), // Teks hijau tua
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          label: 'Beranda',
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Statistik'),
        const BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
        const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
      ],
    ), // Penutup BottomNavigationBar

      // -- BAGIAN ISI (BODY) --
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header (Profil & Notifikasi)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage('https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png'), // Placeholder gambar profil
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Halo,', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text('M. Yusri Rasya', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B8A44))),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.notifications_outlined, color: Color(0xFF1B8A44)),
                ],
              ),
              const SizedBox(height: 24),

              // 2. Kartu Saldo Utama (Hijau)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B8A44),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SALDO UTAMA', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    const Text('Rp 2.450.000', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                       color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.trending_down, color: Colors.white, size: 16),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Pengeluaran Bulan Ini', style: TextStyle(color: Colors.white70, fontSize: 10)),
                                  Text('Rp 845.000', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                          const Icon(Icons.chevron_right, color: Colors.white, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Kategori (Judulnya saja dulu)
              const Text('Kategori', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // Tempat untuk deretan ikon menu Kategori nantinya...
              Wrap(
                spacing: 25, // Jarak antar ikon ke samping
                runSpacing: 20, // Jarak antar ikon ke bawah
                alignment: WrapAlignment.center,
                children: [
                  // 1. Makanan
                  Container(
          width: 95, // Lebar pembungkus putih luar
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white, // Background kotak luar
            borderRadius: BorderRadius.circular(16), // Sudut melengkung untuk kotak putih
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Pembungkus Ikon (Sekarang berbentuk LINGKARAN)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.green.shade50, 
                  shape: BoxShape.circle, // Ini yang mengubah kotaknya jadi lingkaran penuh
                ),
                child: const Icon(Icons.restaurant, color: Colors.green, size: 28),
              ),
              const SizedBox(height: 12),
              // Teks Kategori
              const Text('MAKANAN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                  // 2. Minuman
                 Container(
          width: 95, // Lebar pembungkus putih luar
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white, // Background kotak luar
            borderRadius: BorderRadius.circular(16), // Sudut melengkung
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08), // Menggunakan withValues yang tidak error
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Pembungkus Ikon Minuman (Bentuk LINGKARAN Biru)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.cyan.shade50, // Warna background biru muda
                  shape: BoxShape.circle, 
                ),
                child: const Icon(Icons.local_cafe, color: Colors.cyan, size: 28), // Ikon cangkir biru
              ),
              const SizedBox(height: 12),
              // Teks Kategori
              const Text('MINUMAN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                  // 3. Transportasi
                 // 3. Transportasi
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50, 
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.directions_bus, color: Colors.orange, size: 28),
              ),
              const SizedBox(height: 12),
              const Text('TRANSPORTASI', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                  // 4. Hiburan
                  // 4. Hiburan
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.red.shade50, 
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.movie, color: Colors.red, size: 28),
              ),
              const SizedBox(height: 12),
              const Text('HIBURAN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                  // 5. Sembako
                  Container(
          width: 95, // Lebar pembungkus putih luar
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white, // Background kotak luar
            borderRadius: BorderRadius.circular(16), // Sudut melengkung
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08), // Menggunakan withValues yang tidak error
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Pembungkus Ikon Minuman (Bentuk LINGKARAN Biru)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.cyan.shade50, // Warna background biru muda
                  shape: BoxShape.circle, 
                ),
                child: const Icon(Icons.local_cafe, color: Colors.cyan, size: 28), // Ikon cangkir biru
              ),
              const SizedBox(height: 12),
              // Teks Kategori
              const Text('MINUMAN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),// 5. Sembako
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.lightGreen.shade50, 
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.shopping_bag, color: Colors.lightGreen, size: 28),
              ),
              const SizedBox(height: 12),
              const Text('SEMBAKO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                      // 6. Lainnya
                  // 6. Lainnya
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100, 
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.more_horiz, color: Colors.grey, size: 28),
              ),
              const SizedBox(height: 12),
              const Text('LAINNYA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
                ],
              ),
              
              const SizedBox(height: 24),

              // 4. Riwayat Transaksi (List)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Riwayat Transaksi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text('Hari Ini', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 16),

              // Contoh 1 Item Transaksi (Quaker Oats)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.shopping_bag, color: Colors.green),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Beli Quaker Oats', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Indomaret Point', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text('- Rp25.000', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                        Text('12:45', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Contoh Item Transaksi 2
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.sports_esports, color: Colors.orange),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Top Up Mobile Legends', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Codashop', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text('- Rp55.000', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                        Text('09:30', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 80), // Memberi jarak agar tidak tertutup tombol bawah
            ],
          ),
        ),
      ),
    );
  }
}