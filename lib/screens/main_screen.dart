import 'package:flutter/material.dart';
import '../data/app_data.dart';
// Import semua screen
import 'home_screen.dart';
import 'shop_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Fungsi sakral untuk memaksa UI update saat ada perubahan data di screen lain
  void _updateUI() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // FIX UTAMA: List screen dipindahkan ke dalam method build agar mendeteksi perubahan state.
    // OrdersScreen() dipanggil BERSIH tanpa parameter onRefresh, jadi tidak akan error lagi
    // dengan file orders_screen.dart milikmu. Kata kunci 'const' juga sudah dibuang.
    final List<Widget> _screens = [
      HomeScreen(onRefresh: _updateUI),
      ShopScreen(onRefresh: _updateUI),
      CartScreen(onRefresh: _updateUI),
      OrdersScreen(), // FIX: Dipanggil biasa tanpa parameter agar tidak error!
      const ProfileScreen(),
    ];

    return Scaffold(
      // Menggunakan penanganan IndexedStack dengan list yang dinamis
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) {
          setState(() {
            _selectedIndex = i;
          });
          // FIX KEDUA: Setiap kali user klik menu bawah, fungsi _updateUI() ini akan
          // memaksa IndexedStack untuk me-refresh dan menggambar ulang halaman tujuan.
          // Jadi saat kamu pindah dari Cart ke Orders, datanya otomatis langsung ter-update gres!
          _updateUI();
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(AppData.cartItems.length.toString()),
              isLabelVisible: AppData.cartItems.isNotEmpty,
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text(AppData.orders.length.toString()),
              isLabelVisible: AppData.orders.isNotEmpty,
              child: const Icon(Icons.receipt_long),
            ),
            label: 'Orders',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
