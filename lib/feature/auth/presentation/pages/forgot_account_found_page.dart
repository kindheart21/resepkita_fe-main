import 'package:flutter/material.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';

import 'auth_scaffold.dart';

class ForgotAccountFoundPage extends StatelessWidget {
  static const routeName = '/forgot-account-found';

  const ForgotAccountFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 18,
                  child: Icon(Icons.person),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Agus* H********\nAgus7***@gmail.com',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          AppButton(
            label: 'Lanjut',
            onPressed: () {
              Navigator.pushNamed(context, '/forgot-otp');
            },
          ),
        ],
      ),
    );
  }
}
