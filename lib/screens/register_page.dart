import 'package:flutter/material.dart';
import '../models/auth_store.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _agreed = false;

  void _handleRegister() {
    String name = _nameController.text;
    String phone = _phoneController.text.replaceAll(' ', '');
    String password = _passwordController.text;

    if (name.isEmpty || phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Iltimos, barcha maydonlarni to\'ldiring!'), backgroundColor: Colors.orange),
      );
      return;
    }

    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foydalanish shartlariga rozilik bildiring!'), backgroundColor: Colors.orange),
      );
      return;
    }

    // Foydalanuvchini saqlash
    AuthStore.users[phone] = password;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ro\'yxatdan o\'tish muvaffaqiyatli! Endi tizimga kiring.'), backgroundColor: Colors.green),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)), title: const Text('Ro\'yxatdan o\'tish', style: TextStyle(fontSize: 14)), titleSpacing: 0),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Hisob yaratish', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        const SizedBox(height: 8),
        const Text('Davom etish uchun ma\'lumotlaringizni kiriting va bank xizmatlaridan foydalaning.', style: TextStyle(color: Color(0xFF667085), fontSize: 14, height: 1.5)),
        const SizedBox(height: 32),
        _regField('To\'liq ism', 'Ism va familiyangizni kiriting', Icons.person_outline, controller: _nameController),
        const SizedBox(height: 20),
        _regField('Telefon raqami', '90 123 45 67', Icons.phone_outlined, prefix: '+998 ', controller: _phoneController),
        const SizedBox(height: 20),
        _regField('Parol yaratish', 'Kamida 8 ta belgi', Icons.lock_outline, isPass: true, suffix: Icons.visibility_off_outlined, controller: _passwordController),
        const SizedBox(height: 20),
        Row(children: [Checkbox(value: _agreed, onChanged: (v) => setState(() => _agreed = v ?? false), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))), const Expanded(child: Text.rich(TextSpan(text: 'Men ', style: TextStyle(fontSize: 12), children: [TextSpan(text: 'Foydalanish shartlari', style: TextStyle(color: Color(0xFFE65100))), TextSpan(text: ' va maxfiylik siyosatiga roziman.')])))]),
        const SizedBox(height: 32),
        ElevatedButton(onPressed: _handleRegister, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Ro\'yxatdan o\'tish', style: TextStyle(fontWeight: FontWeight.bold))),
        const SizedBox(height: 40),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Profilingiz bormi? '), GestureDetector(onTap: () => Navigator.pop(context), child: const Text('Tizimga kirish', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold)))]),
      ])),
    );
  }
  Widget _regField(String l, String h, IconData i, {required TextEditingController controller, String? prefix, bool isPass = false, IconData? suffix}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF344054))), const SizedBox(height: 8), TextField(controller: controller, obscureText: isPass, decoration: InputDecoration(prefixIcon: Icon(i, size: 20), prefixText: prefix, hintText: h, suffixIcon: Icon(suffix, size: 20), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD)))))]);
}
