import 'package:flutter/material.dart';
import 'process_map_page.dart';

class SuccessPage extends StatelessWidget {
  final String amount;
  const SuccessPage({super.key, required this.amount});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Muvaffaqiyatli'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.green.withOpacity(0.1),
                child: const Icon(Icons.check, color: Colors.green, size: 40),
              ),
            ),
            const SizedBox(height: 24),
            const Text('To\'lov muvaffaqiyatli', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            Text('$amount UZS', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.orange)),
            const SizedBox(height: 32),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _row('Qabul qiluvchi', 'Sarvar Pardayev', b: true),
                  const Divider(height: 30),
                  _row('Sana va vaqt', '24.05.2024, 14:30'),
                  const Divider(height: 30),
                  _row('Tranzaksiya', 'TXN987654321', c: true),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ProcessMapPage())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE65100),
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Jarayon xaritasini ko\'rish', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String l, String v, {bool b = false, bool c = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Row(
            children: [
              Text(v, style: TextStyle(fontWeight: b ? FontWeight.bold : FontWeight.w500)),
              if (c) const Icon(Icons.copy, size: 14, color: Colors.orange),
            ],
          )
        ],
      );
}
