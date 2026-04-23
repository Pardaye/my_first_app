import 'package:flutter/material.dart';
import 'main_screen.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});
  @override
  State<SecurityPage> createState() => _SecurityPageState();
}
class _SecurityPageState extends State<SecurityPage> {
  String _pin = "";
  void _onKey(dynamic k) {
    setState(() {
      if (k is String && _pin.length < 4) { _pin += k; if (_pin.length == 4) Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const MainScreen()), (r) => false); }
      else if (k is IconData && _pin.isNotEmpty) { _pin = _pin.substring(0, _pin.length - 1); }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Tasdiqlash', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), centerTitle: true),
      body: Column(children: [
        const SizedBox(height: 30),
        const CircleAvatar(radius: 40, backgroundColor: Color(0xFFF2F4F7), child: Icon(Icons.fingerprint, size: 45, color: Color(0xFF2970FF))),
        const SizedBox(height: 40),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (i) => Container(margin: const EdgeInsets.symmetric(horizontal: 8), width: 50, height: 60, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: i == _pin.length ? const Color(0xFF2970FF) : Colors.grey.shade200, width: 2)), child: Center(child: Text(i < _pin.length ? _pin[i] : "", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2970FF))))))),
        const Spacer(),
        Container(padding: const EdgeInsets.symmetric(vertical: 20), color: const Color(0xFFF9FAFB), child: Column(children: [_row(['1','2','3']), _row(['4','5','6']), _row(['7','8','9']), _row([null,'0',Icons.backspace_outlined])]))
      ]),
    );
  }
  Widget _row(List<dynamic> ks) => Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: ks.map((k) => k == null ? const SizedBox(width: 80) : TextButton(onPressed: () => _onKey(k), style: TextButton.styleFrom(minimumSize: const Size(80, 80)), child: k is IconData ? Icon(k, color: Colors.black, size: 28) : Text(k.toString(), style: const TextStyle(fontSize: 26, color: Colors.black, fontWeight: FontWeight.w500)))).toList());
}
