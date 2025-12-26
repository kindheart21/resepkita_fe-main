import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_event.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_state.dart';

import 'auth_scaffold.dart';

class RegisterUsernamePage extends StatefulWidget {
  static const routeName = '/register-username';

  const RegisterUsernamePage({super.key});

  @override
  State<RegisterUsernamePage> createState() => _RegisterUsernamePageState();
}

class _RegisterUsernamePageState extends State<RegisterUsernamePage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose(); // ✅ penting
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'username anda akan digunakan untuk\n'
                'menampilkan akun anda supaya dapat\n'
                'dilihat oleh pengguna lain',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 24),

              AppTextField(
                label: 'Buat username baru',
                hint: '',
                controller: _controller,
                keyboardType: TextInputType.text,
              ),

              if (state.usernameTaken)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    'username sudah digunakan',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.error,
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              AppButton(
                label: 'Kirim',
                onPressed: () {
                  context.read<AuthBloc>().add(
                        CheckUsernameEvent(
                          _controller.text.trim(),
                        ),
                      );
                },
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'best username',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
