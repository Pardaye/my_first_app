import 'package:flutter/material.dart';
import 'main_screen.dart';

class ProcessMapPage extends StatelessWidget {
  const ProcessMapPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: const BackButton(),
        title: const Text('Jarayon xaritasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7F2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFE6D5)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Muvaffaqiyatli yakunlash',
                    style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Amaliyot muvaffaqiyatli bajarildi. Endi tizim ma\'lumotlarni sinxronlashga va asosiy dashboardga qaytishga tayyor.',
                    style: TextStyle(color: Color(0xFF667085), fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _timelineStep(
              Icons.check,
              'Yakuniy holat',
              'Ekran 9 va Ekran 5 muvaffaqiyatli yakunlandi.',
              isDone: true,
              badge: 'BAJARILDI',
            ),
            _timelineStep(Icons.ads_click, 'Amalni tasdiqlash', '\'Asosiy ekranga qaytish\' tugmasi bosilganda jarayon yangilanadi.', isCurrent: true),
            _timelineStep(
              Icons.sync,
              'Sinxronizatsiya',
              'Ma\'lumotlar server bilan bog\'lanib, kesh tozalanadi va yangi ma\'lumotlar yuklanadi.',
              hasProgress: true,
              progress: 0.67,
            ),
            _timelineStep(Icons.grid_view_rounded, 'Asosiy Dashboard', 'Siz Ekran 4 ga yo\'naltirildingiz. Barcha ma\'lumotlar yangilandi.', isDark: true, isLast: true),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (c) => const MainScreen()),
                (r) => false,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE65100),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Asosiy ekranga qaytish >'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _timelineStep(
    IconData i,
    String t,
    String d, {
    bool isDone = false,
    bool isCurrent = false,
    bool isDark = false,
    bool isLast = false,
    String? badge,
    bool hasProgress = false,
    double progress = 0.0,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: isDark ? const Color(0xFF1D2939) : (isDone || isCurrent ? const Color(0xFFE65100) : const Color(0xFFEAECF0)),
                child: Icon(i, color: Colors.white, size: 16),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: const Color(0xFFFFE6D5))),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1D2939) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: isCurrent ? Border.all(color: const Color(0xFFE65100), width: 1.5) : Border.all(color: const Color(0xFFEAECF0)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        t,
                        style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1D2939), fontSize: 14),
                      ),
                      if (badge != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: const Color(0xFFD1FADF), borderRadius: BorderRadius.circular(4)),
                          child: Text(
                            badge,
                            style: const TextStyle(color: Color(0xFF039855), fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        )
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(d, style: TextStyle(color: isDark ? Colors.white70 : const Color(0xFF667085), fontSize: 12, height: 1.4)),
                  if (hasProgress) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: const Color(0xFFF2F4F7),
                            color: const Color(0xFFE65100),
                            minHeight: 6,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF667085)),
                        )
                      ],
                    )
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
