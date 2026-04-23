import 'package:flutter/material.dart';
import 'payments_page.dart';
import 'add_card_page.dart';
import 'success_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 40, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFF27AE60), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [Icon(Icons.check_circle_outline, color: Colors.white, size: 20), SizedBox(width: 12), Expanded(child: Text('Karta muvaffaqiyatli qo\'shildi!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 13))), Icon(Icons.close, color: Colors.white, size: 16)]),
          ),
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFFE65100), Color(0xFFD84315)])),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Umumiy balans', style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 8),
              const Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('16,700,000', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)), SizedBox(width: 8), Padding(padding: EdgeInsets.only(bottom: 6), child: Text('UZS', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold)))]),
              const SizedBox(height: 24),
              Row(children: [_btn(Icons.add_circle_outline, 'To\'ldirish'), const SizedBox(width: 12), _btn(Icons.trending_up, 'Monitoring')]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _srv(Icons.account_balance_wallet_outlined, 'O\'tkazmalar'),
              _srv(Icons.receipt_long_outlined, 'To\'lovlar', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PaymentsPage()))),
              _srv(Icons.qr_code_scanner, 'Skaner'),
              _srv(Icons.more_horiz, 'Yana'),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Bank kartalari', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const AddCardPage())), child: const Text('Barchasi >', style: TextStyle(color: Colors.orange)))]),
          ),
          SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [_card('HUMO', 'Debet Karta', '4,250,000', '4412', const Color(0xFF1D2939), isNew: true), const SizedBox(width: 12), _card('UZCARD', 'Asosiy karta', '8,200,000', '8842', const Color(0xFF3F51B5))])),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('So\'nggi amallar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const Text('Hammasi', style: TextStyle(color: Colors.grey))]),
          ),
          _tx(context, 'Beeline Mobile', 'Bugun, 10:45', '-25,000 UZS', Icons.wifi_tethering, Colors.blue),
          _tx(context, 'O\'tkazma (Jasur A.)', 'Kecha, 22:10', '+1,200,000 UZS', Icons.arrow_upward, Colors.green, isInc: true),
          _tx(context, 'Korzinka.uz', 'Kecha, 18:30', '-184,000 UZS', Icons.shopping_bag_outlined, Colors.orange),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }
  Widget _btn(IconData i, String t) => Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 10), decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, color: Colors.white, size: 18), const SizedBox(width: 8), Text(t, style: const TextStyle(color: Colors.white, fontSize: 13))])));
  Widget _srv(IconData i, String t, {VoidCallback? onTap}) => GestureDetector(onTap: onTap, child: Column(children: [Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)), child: Icon(i, color: const Color(0xFFE65100))), const SizedBox(height: 8), Text(t, style: const TextStyle(fontSize: 11, color: Colors.grey))]));
  Widget _card(String type, String name, String sum, String last, Color bg, {bool isNew = false}) => Container(width: 280, height: 160, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20), border: isNew ? Border.all(color: Colors.orange, width: 2) : null), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(type, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)), if (isNew) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(4)), child: const Text('YANGI', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)))]), const SizedBox(height: 4), Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)), const Spacer(), Text('**** $last', style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)), const SizedBox(height: 8), Text('$sum UZS', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]));
  Widget _tx(BuildContext context, String t, String s, String a, IconData i, Color c, {bool isInc = false}) => Container(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: ListTile(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => SuccessPage(amount: a.replaceAll(RegExp(r'[^0-9]'), "")))), leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c)), title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)), subtitle: Text(s, style: const TextStyle(fontSize: 12)), trailing: Text(a, style: TextStyle(fontWeight: FontWeight.bold, color: isInc ? Colors.green : Colors.red))));
}
