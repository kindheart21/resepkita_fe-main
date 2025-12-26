import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic>? profile;

  Future<void> loadProfile() async {
    final user = FirebaseAuth.instance.currentUser!;
    final snap = await FirebaseDatabase.instance.ref('users/${user.uid}').get();
    final data = snap.value;

    if (data is Map) {
      setState(() => profile = Map<String, dynamic>.from(data));
    }
  }

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              // tidak perlu Navigator, AuthGate akan otomatis balik ke Login
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: profile == null
            ? const Center(child: CircularProgressIndicator())
            : Text(
                'UID: ${user?.uid}\n'
                'Email: ${profile?['email']}\n'
                'Username: ${profile?['username'] ?? (profile?['profile']?['username'])}\n'
                'Profile: ${profile?['profile']}',
              ),
      ),
    );
  }
}
