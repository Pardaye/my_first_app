import 'package:flutter/material.dart';

class AddCardPage extends StatelessWidget {
  const AddCardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Yangi karta qo\'shish', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFF37335), Color(0xFFFD8112)]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.grid_view, color: Colors.white30, size: 40),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                        child: const Text('HUMO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Text('KARTA RAQAMI', style: TextStyle(color: Colors.white54, fontSize: 10)),
                  const Text('**** **** **** ****', style: TextStyle(color: Colors.white, fontSize: 22, letterSpacing: 4)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('KARTA EGASI', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          const Text('SARVAR PARDAYEV', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('AMAL QILISH MUDDATI', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          const Text('00/00', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text('KARTA TURI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _t('VISA', true),
                _t('MC', false),
                _t('Uzcard', false),
                _t('Humo', false),
              ],
            ),
            const SizedBox(height: 24),
            _i('Karta raqami', '0000 0000 0000 0000', s: Icons.camera_alt_outlined),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _i('Amal qilish muddati', 'MM/YY')),
                const SizedBox(width: 16),
                Expanded(child: _i('CVV', '***', s: Icons.help_outline)),
              ],
            ),
            const SizedBox(height: 20),
            _i('Karta egasining ismi', 'SARVAR PARDAYEV', sub: 'IXTIYORIY'),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.green.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: Colors.green, size: 20),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Sizning ma\'lumotlaringiz xavfsiz kanallar orqali shifrlangan holda uzatiladi.',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE65100),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Saqlash'),
                  SizedBox(width: 8),
                  Icon(Icons.check_circle_outline, size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _t(String t, bool s) => Container(
        width: 70,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: s ? Colors.white : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: s ? Colors.orange : Colors.grey.shade200),
        ),
        child: Text(
          t,
          style: TextStyle(
            fontSize: 12,
            fontWeight: s ? FontWeight.bold : FontWeight.normal,
            color: s ? Colors.orange : Colors.grey,
          ),
        ),
      );

  Widget _i(String l, String h, {IconData? s, String? sub}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              if (sub != null) Text(sub, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: h,
              suffixIcon: Icon(s, color: Colors.grey, size: 20),
              filled: true,
              fillColor: const Color(0xFFF9FAFB),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ],
      );
}
