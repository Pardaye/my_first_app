import 'package:flutter/material.dart';
import 'login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Center(
              child: Stack(
                children: [
                  CircleAvatar(radius: 50, backgroundColor: Color(0xFFEAECF0), child: Icon(Icons.person, size: 50, color: Colors.grey)),
                  Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 15, backgroundColor: Color(0xFFE65100), child: Icon(Icons.edit, color: Colors.white, size: 16)))
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Sarvar Pardayev', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('+998 90 123 45 67', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _section("ASOSIY SOZLAMALAR", [
              _item(Icons.person_outline, 'Shaxsiy ma\'lumotlar', 'Ism, familiya va kontaktlar', Colors.blue),
              _item(Icons.security_outlined, 'Xavfsizlik', 'Biometrika, parolni o\'zgartirish', Colors.orange),
              _item(Icons.notifications_none_outlined, 'Bildirishnomalar', 'Xabarlar va eslatmalar', Colors.deepOrangeAccent),
            ]),
            const SizedBox(height: 20),
            _section("ILOVA", [
              _item(Icons.language_outlined, 'Ilova tili', 'O\'zbek tili tanlangan', Colors.blueAccent),
              _item(Icons.help_outline, 'Yordam markazi', 'Savollar va qo\'llab-quvvatlash', Colors.green),
            ]),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const LoginPage()), (r) => false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFEBEE),
                  foregroundColor: Colors.red,
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.logout), SizedBox(width: 8), Text('Chiqish', style: TextStyle(fontWeight: FontWeight.bold))],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> items) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey, letterSpacing: 0.5))),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))]),
              child: Column(children: items),
            ),
          ],
        ),
      );

  Widget _item(IconData i, String t, String s, Color c) => ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c, size: 20)),
        title: Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        subtitle: Text(s, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        trailing: const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
      );
}
