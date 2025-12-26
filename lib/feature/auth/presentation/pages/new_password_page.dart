import 'package:flutter/material.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';

import 'auth_scaffold.dart';

class NewPasswordPage extends StatefulWidget {
  static const routeName = '/new-password';

  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final _newPassC = TextEditingController();
  final _confirmPassC = TextEditingController();

  @override
  void dispose() {
    _newPassC.dispose();
    _confirmPassC.dispose();
    super.dispose();
  }

  void _submit() {
    final p1 = _newPassC.text;
    final p2 = _confirmPassC.text;

    if (p1.isEmpty || p2.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password wajib diisi')),
      );
      return;
    }

    if (p1.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password minimal 6 karakter')),
      );
      return;
    }

    if (p1 != p2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Konfirmasi password tidak sama')),
      );
      return;
    }

    // TODO: panggil API/Firebase untuk update password kalau memang ada proses resetnya

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password berhasil diperbarui')),
    );

    Navigator.popUntil(context, ModalRoute.withName('/login'));
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Buat kata sandi baru',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.text),
          ),
          const SizedBox(height: 24),
          AppTextField(
            label: 'Masukkan kata sandi baru',
            hint: '',
            controller: _newPassC,
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Ketik ulang kata sandi baru',
            hint: '',
            controller: _confirmPassC,
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
          ),
          const SizedBox(height: 24),
          AppButton(
            label: 'Kirim',
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
