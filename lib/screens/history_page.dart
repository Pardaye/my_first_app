import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: AppBar(title: const Text('To\'lovlar tarixi')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _hItem('Korzinka', '14:20 · Oziq-ovqat', '- 145,000 UZS', Icons.shopping_basket_outlined, Colors.orange),
            _hItem('Oylik maosh', '10:05 · Tushum', '+ 8,500,000 UZS', Icons.account_balance_wallet_outlined, Colors.green, isInc: true),
          ],
        ),
      );

  Widget _hItem(String t, String s, String a, IconData i, Color c, {bool isInc = false}) => Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(i, color: c),
          ),
          title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(s),
          trailing: Text(a, style: TextStyle(fontWeight: FontWeight.bold, color: isInc ? Colors.green : Colors.black)),
        ),
      );
}
