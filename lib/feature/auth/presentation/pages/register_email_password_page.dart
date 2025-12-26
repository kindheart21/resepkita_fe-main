import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';

import 'auth_scaffold.dart';
import 'register_otp_page.dart';

/// ✅ Arguments untuk halaman OTP EMAIL
class RegisterOtpArgs {
  final String email;
  RegisterOtpArgs({required this.email});
}

class RegisterEmailPasswordPage extends StatefulWidget {
  static const routeName = '/register-email-password';
  const RegisterEmailPasswordPage({super.key});

  @override
  State<RegisterEmailPasswordPage> createState() =>
      _RegisterEmailPasswordPageState();
}

class _RegisterEmailPasswordPageState extends State<RegisterEmailPasswordPage> {
  final _emailC = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _emailC.dispose();
    super.dispose();
  }

  Future<void> _sendOtpEmail() async {
    final email = _emailC.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email tidak valid')),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      /// 🔥 PANGGIL BACKEND KAMU UNTUK KIRIM OTP EMAIL
      /// GANTI URL SESUAI BACKEND
      final res = await http.post(
        Uri.parse('https://API_KAMU/send-email-otp'),
        body: {'email': email},
      );

      if (!mounted) return;

      if (res.statusCode == 200) {
        Navigator.pushNamed(
          context,
          RegisterOtpPage.routeName,
          arguments: RegisterOtpArgs(email: email),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal mengirim OTP ke email')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi error: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Masukkan email untuk menerima OTP\nmelanjutkan membuat akun baru',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.text),
          ),
          const SizedBox(height: 24),

          AppTextField(
            label: 'Email',
            hint: 'contoh@gmail.com',
            controller: _emailC,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 24),

          AppButton(
            label: _loading ? 'Loading...' : 'Kirim OTP',
            onPressed: _loading ? null : _sendOtpEmail,
          ),
        ],
      ),
    );
  }
}
