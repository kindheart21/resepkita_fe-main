import 'package:flutter/material.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/otp_fields.dart';

import 'auth_scaffold.dart';

class ForgotOtpPage extends StatelessWidget {
  static const routeName = '/forgot-otp';

  const ForgotOtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'kami akan mengirimkan kode otp\n'
            'ke (contoh@gmail.com)',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.text),
          ),
          const SizedBox(height: 24),
          const OtpFields(),
          const SizedBox(height: 16),
          AppButton(
            label: 'Kirim kode',
            onPressed: () {},
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'verifikasi',
            onPressed: () {
              Navigator.pushNamed(context, '/new-password');
            },
          ),
        ],
      ),
    );
  }
}
