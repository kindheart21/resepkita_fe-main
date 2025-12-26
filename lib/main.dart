import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:resepkita_fe/feature/auth/presentation/pages/login_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/register_name_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/register_email_password_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/register_otp_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/register_username_page.dart';

// Forgot password pages
import 'package:resepkita_fe/feature/auth/presentation/pages/forgot_find_account_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/forgot_account_found_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/forgot_otp_page.dart';
import 'package:resepkita_fe/feature/auth/presentation/pages/new_password_page.dart';

import 'firebase_options.dart';
import 'core/theme/app_colors.dart';
import 'feature/auth/presentation/bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ResepKita',
        theme: ThemeData(
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: AppColors.background,
        ),
        initialRoute: LoginPage.routeName,
        routes: {
          // AUTH
          LoginPage.routeName: (_) => const LoginPage(),
          RegisterNamePage.routeName: (_) => const RegisterNamePage(),
          RegisterEmailPasswordPage.routeName: (_) =>
              const RegisterEmailPasswordPage(),
          RegisterOtpPage.routeName: (_) => const RegisterOtpPage(),
          RegisterUsernamePage.routeName: (_) => const RegisterUsernamePage(),

          // FORGOT PASSWORD
          ForgotFindAccountPage.routeName: (_) => const ForgotFindAccountPage(),
          ForgotAccountFoundPage.routeName: (_) =>
              const ForgotAccountFoundPage(),
          ForgotOtpPage.routeName: (_) => const ForgotOtpPage(),
          NewPasswordPage.routeName: (_) => const NewPasswordPage(),

          // ✅ PENTING: route sukses, biar gak error kalau masih dipakai
          '/register-success': (_) => const RegisterUsernamePage(),
        },
      ),
    );
  }
}
