import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login_page.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 🔍 DEBUG (boleh dihapus nanti)
        debugPrint('AUTHGATE STATUS: ${snapshot.data?.uid}');

        // loading awal saat Firebase cek session
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ✅ sudah login
        if (snapshot.hasData && snapshot.data != null) {
          return const HomePage();
        }

        // ❌ belum login
        return const LoginPage();
      },
    );
  }
}
