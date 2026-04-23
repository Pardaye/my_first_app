import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'history_page.dart';
import 'payments_page.dart';
import 'process_map_page.dart';
import 'profile_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int _idx = 0;
  final List<Widget> _pgs = [const DashboardPage(), const HistoryPage(), const PaymentsPage(), const ProcessMapPage(), const ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pgs[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx, type: BottomNavigationBarType.fixed, selectedItemColor: const Color(0xFFE65100), unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _idx = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Asosiy'),
          BottomNavigationBarItem(icon: Icon(Icons.history_outlined), label: 'Tarix'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'To\'lovlar'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Xizmatlar'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}
