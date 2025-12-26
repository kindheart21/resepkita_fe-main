import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_event.dart';
import 'package:resepkita_fe/feature/auth/presentation/bloc/auth_state.dart';

import 'auth_scaffold.dart';

class ForgotFindAccountPage extends StatefulWidget {
  static const routeName = '/forgot-find-account';

  const ForgotFindAccountPage({super.key});

  @override
  State<ForgotFindAccountPage> createState() => _ForgotFindAccountPageState();
}

class _ForgotFindAccountPageState extends State<ForgotFindAccountPage> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const ResetAuthFlagsEvent());
  }

  @override
  void dispose() {
    _controller.dispose(); // ✅ penting
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (!state.isLoading && state.accountFound) {
            if (!mounted) return;
            Navigator.pushNamed(context, '/forgot-account-found');
          }
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Temukan akun anda\n'
                'Masukan username atau email anda',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 24),

              AppTextField(
                label: 'Username / Email',
                hint: '',
                controller: _controller,
                keyboardType: TextInputType.emailAddress,
              ),

              if (!state.isLoading && !state.accountFound)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    'Maaf, kami tidak menemukan akun tersebut',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.error,
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              AppButton(
                label: state.isLoading ? 'Mencari...' : 'Cari',
                onPressed: state.isLoading
                    ? null
                    : () {
                        context.read<AuthBloc>().add(
                              FindAccountEvent(
                                _controller.text.trim(),
                              ),
                            );
                      },
              ),

              const SizedBox(height: 8),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'tidak dapat menemukan akun anda?',
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
