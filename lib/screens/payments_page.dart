import 'package:flutter/material.dart';
import 'payment_amount_page.dart';
import 'communal_payments_page.dart';

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(title: const Text('To\'lovlar'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _p(
            context,
            Icons.podcasts,
            'Mobil aloqa',
            'MTS, Beeline, Ucell, Uzmobile',
            Colors.blue,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PaymentAmountPage())),
          ),
          _p(
            context,
            Icons.home_outlined,
            'Kommunal to\'lovlar',
            'Elektr, Gaz, Suv, Issiqlik',
            Colors.orange,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const CommunalPaymentsPage())),
          ),
          _p(context, Icons.wifi, 'Internet xizmatlari', 'Sarkor, Uzonline, TPS', Colors.purple),
          _p(context, Icons.tv, 'Televideniye', 'UzDigital TV, IPTV', Colors.red),
        ],
      ),
    );
  }

  Widget _p(BuildContext context, IconData i, String t, String d, Color c, {VoidCallback? onTap}) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          onTap: onTap,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(i, color: c),
          ),
          title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(d, style: const TextStyle(fontSize: 12)),
          trailing: const Icon(Icons.chevron_right, size: 18),
        ),
      );
}
