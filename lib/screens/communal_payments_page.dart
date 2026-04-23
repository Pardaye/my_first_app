import 'package:flutter/material.dart';

class CommunalPaymentsPage extends StatelessWidget {
  const CommunalPaymentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Kommunal to\'lovlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Xizmat yetkazib beruvchini qidirish',
                hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFFEAECF0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TEZKOR TO\'LOVLAR',
                    style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _quick(Icons.bolt, 'Elektr'),
                      _quick(Icons.opacity, 'Suv'),
                      _quick(Icons.cyclone, 'Gaz'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'XIZMAT TURLARI',
                    style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      _srvCard(Icons.bolt, 'Elektr energiyasi'),
                      _srvCard(Icons.local_fire_department, 'Tabiiy gaz'),
                      _srvCard(Icons.opacity, 'Ichimlik suvi'),
                      _srvCard(Icons.thermostat, 'Issiq suv va Isitish'),
                      _srvCard(Icons.delete_outline, 'Chiqindilarni olib chiqish'),
                      _srvCard(Icons.settings_input_antenna, 'Uy telefoni va Internet'),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quick(IconData i, String t) => Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7F2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.orange.shade100),
            ),
            child: Icon(i, color: const Color(0xFFE65100), size: 24),
          ),
          const SizedBox(height: 8),
          Text(t, style: const TextStyle(fontSize: 11, color: Colors.black54)),
        ],
      );

  Widget _srvCard(IconData i, String t) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(8)),
              child: Icon(i, color: const Color(0xFFE65100), size: 20),
            ),
            const Spacer(),
            Text(
              t,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1D2939)),
            ),
          ],
        ),
      );
}
