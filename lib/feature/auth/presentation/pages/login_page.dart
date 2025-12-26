import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:resepkita_fe/core/theme/app_colors.dart';
import 'package:resepkita_fe/core/widgets/app_button.dart';
import 'package:resepkita_fe/core/widgets/app_text_field.dart';

import 'auth_scaffold.dart';

class LoginPage extends StatefulWidget {
  static const routeName = '/login';
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userOrEmailC = TextEditingController();
  final _passwordC = TextEditingController();

  bool _loading = false;

  @override
  void dispose() {
    _userOrEmailC.dispose();
    _passwordC.dispose();
    super.dispose();
  }

  bool _looksLikeEmail(String s) => s.contains('@');

  String _normalizeUsername(String s) => s.trim().toLowerCase();
  String _normalizeEmail(String s) => s.trim();

  // Ambil email dari node public: usernames/{username}/email
  Future<String?> _findEmailByUsername(String usernameRaw) async {
    final username = _normalizeUsername(usernameRaw);
    if (username.isEmpty) return null;

    final snap = await FirebaseDatabase.instance
        .ref('usernames/$username/email')
        .get();

    if (!snap.exists || snap.value == null) return null;
    return snap.value.toString();
  }

  Future<void> _testReadUserProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint("❌ BELUM LOGIN");
      return;
    }

    final snap = await FirebaseDatabase.instance.ref('users/${user.uid}').get();
    debugPrint("✅ DATA USER DARI RTDB: ${snap.value}");
  }

  Future<void> _login() async {
    final inputRaw = _userOrEmailC.text;
    final password = _passwordC.text; // jangan trim password

    final input = inputRaw.trim();

    if (input.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username/Email dan password wajib diisi')),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      String email = input;

      // Kalau user mengetik username, cari email dulu dari RTDB /usernames
      if (!_looksLikeEmail(input)) {
        final foundEmail = await _findEmailByUsername(input);

        // ✅ Jangan pakai context setelah await tanpa guard mounted
        if (!mounted) return;

        if (foundEmail == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Username tidak ditemukan')),
          );
          return;
        }
        email = foundEmail;
      }

      email = _normalizeEmail(email);

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = FirebaseAuth.instance.currentUser;
      debugPrint("✅ LOGIN BERHASIL");
      debugPrint("UID: ${user?.uid}");
      debugPrint("EMAIL: ${user?.email}");

      await _testReadUserProfile();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login berhasil')),
      );

      // ✅ arahkan ke halaman home kamu (ubah sesuai route)
      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      String msg = 'Login gagal';

      // Firebase terbaru sering pakai invalid-credential
      if (e.code == 'user-not-found') msg = 'Akun tidak ditemukan';
      if (e.code == 'wrong-password') msg = 'Password salah';
      if (e.code == 'invalid-email') msg = 'Format email tidak valid';
      if (e.code == 'invalid-credential') msg = 'Email/Password salah';
      if (e.code == 'too-many-requests') msg = 'Terlalu banyak percobaan, coba lagi nanti';

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$msg (${e.code})')),
      );
      debugPrint("❌ AUTH ERROR: ${e.code} - ${e.message}");
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi error: $e')),
      );
      debugPrint("❌ ERROR: $e");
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
          AppTextField(
            label: 'Username / Email',
            hint: '',
            controller: _userOrEmailC,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Password',
            obscureText: true,
            hint: '',
            controller: _passwordC,
            keyboardType: TextInputType.visiblePassword,
          ),
          const SizedBox(height: 16),
          AppButton(
            label: _loading ? 'Loading...' : 'Login',
            onPressed: _loading ? null : _login,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.center,
            child: TextButton(
              onPressed: _loading
                  ? null
                  : () {
                      Navigator.pushNamed(context, '/forgot-find-account');
                    },
              child: const Text(
                'lupa kata sandi?',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 11,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          AppButton(
            label: 'Buat akun baru',
            onPressed: _loading
                ? null
                : () {
                    Navigator.pushNamed(context, '/register-name');
                  },
          ),
        ],
      ),
    );
  }
}
