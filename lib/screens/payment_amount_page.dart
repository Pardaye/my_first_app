import 'package:flutter/material.dart';
import 'success_page.dart';

class PaymentAmountPage extends StatefulWidget {
  const PaymentAmountPage({super.key});
  @override
  State<PaymentAmountPage> createState() => _PaymentAmountPageState();
}

class _PaymentAmountPageState extends State<PaymentAmountPage> {
  final TextEditingController _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('To\'lov miqdori', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 30, backgroundColor: const Color(0xFF004D40), child: ClipOval(child: Icon(Icons.business, color: Colors.white.withOpacity(0.5), size: 30))),
                        const SizedBox(width: 16),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Artel Servis', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1D2939))),
                            SizedBox(height: 4),
                            Text('ID:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text('123456789', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 200,
                              child: TextField(
                                controller: _c,
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Color(0xFFE65100)),
                                decoration: const InputDecoration(border: InputBorder.none, hintText: '0'),
                                onChanged: (v) => setState(() {}),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Text(' UZS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF98A2B3))),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(20)),
                          child: const Text.rich(
                            TextSpan(
                              text: 'Sizning balansingiz: ',
                              style: TextStyle(color: Color(0xFF667085), fontSize: 12),
                              children: [TextSpan(text: '12,450,000 UZS', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold))],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text('TEZKOR TANLOV', style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _quickBtn('50,000'),
                      _quickBtn('100,000'),
                      _quickBtn('500,000'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text('IZOH (IXTIYORIY)', style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Masalan: Uy xizmatlari uchun',
                      hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                      suffixIcon: const Icon(Icons.edit_note, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade100)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade100)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => SuccessPage(amount: _c.text.isEmpty ? "0" : _c.text))),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE65100),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text('Davom etish'), SizedBox(width: 8), Icon(Icons.arrow_forward, size: 18)],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickBtn(String amount) => GestureDetector(
        onTap: () => setState(() => _c.text = amount.replaceAll(',', '')),
        child: Container(
          width: 100,
          padding: const EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
          child: Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        ),
      );
}
