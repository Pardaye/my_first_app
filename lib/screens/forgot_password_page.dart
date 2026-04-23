import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)), title: const Text('Login sahifasiga qaytish', style: TextStyle(fontSize: 14)), titleSpacing: 0),
      body: Padding(padding: const EdgeInsets.all(24.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.restart_alt, color: Color(0xFFE65100), size: 28)),
        const SizedBox(height: 24),
        const Text('Parolni tiklash', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        const SizedBox(height: 12),
        const Text('Tasdiqlash kodini olish uchun telefon raqamingizni kiriting. Biz sizga 6 xonali kodni SMS orqali yuboramiz.', style: TextStyle(color: Color(0xFF667085), fontSize: 14, height: 1.5)),
        const SizedBox(height: 32),
        const Text('Telefon raqami', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF344054))),
        const SizedBox(height: 8),
        TextField(decoration: InputDecoration(prefixText: '+998 ', hintText: '---------', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD)))), keyboardType: TextInputType.phone),
        const SizedBox(height: 32),
        ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Kodni yuborish'), SizedBox(width: 8), Icon(Icons.send_outlined, size: 20)])),
        const Spacer(),
        const Center(child: Text('Muammolar yuzaga kelsa qo\'llab-quvvatlash\nmarkaziga murojaat qiling', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF667085), fontSize: 12, height: 1.5))),
        const SizedBox(height: 8),
        const Center(child: Text('Yordam xizmati: 1212', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold, fontSize: 14))),
      ])),
    );
  }
}
