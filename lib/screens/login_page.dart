import 'package:flutter/material.dart';
import '../models/auth_store.dart';
import 'register_page.dart';
import 'forgot_password_page.dart';
import 'security_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    String phone = _phoneController.text.replaceAll(' ', '');
    String password = _passwordController.text;

    if (AuthStore.users.containsKey(phone) && AuthStore.users[phone] == password) {
      Navigator.push(context, MaterialPageRoute(builder: (c) => const SecurityPage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Telefon raqami yoki parol xato!'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(children: [
            const SizedBox(height: 40),
            Container(width: 70, height: 70, decoration: BoxDecoration(color: const Color(0xFFE65100), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.account_balance, color: Colors.white, size: 40)),
            const SizedBox(height: 20),
            const Text('Xush kelibsiz', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Text('Davom etish uchun tizimga kiring', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _inputField("Telefon raqami", "90 123 45 67", controller: _phoneController, i: Icons.phone_outlined, prefix: "+998 "),
            const SizedBox(height: 15),
            _inputField("Parol", "........", controller: _passwordController, p: true, i: Icons.visibility_off_outlined),
            Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ForgotPasswordPage())), child: const Text('Parolni unutdingizmi?', style: TextStyle(color: Color(0xFFE65100), fontSize: 12)))),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _handleLogin,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Kirish'), SizedBox(width: 8), Icon(Icons.login_outlined, size: 18)]),
            ),
            const SizedBox(height: 30),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('Hisobingiz yo\'qmi? '),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RegisterPage())),
                child: const Text('Ro\'yxatdan o\'tish', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold)),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget _inputField(String l, String h, {required TextEditingController controller, bool p = false, IconData? i, String? prefix}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)), const SizedBox(height: 6), TextField(controller: controller, obscureText: p, decoration: InputDecoration(hintText: h, prefixText: prefix, suffixIcon: Icon(i, color: Colors.grey, size: 20), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300))))]);
}
