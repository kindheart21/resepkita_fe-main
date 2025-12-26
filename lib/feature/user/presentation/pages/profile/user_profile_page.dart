import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/feature/user/presentation/bloc/profile/user_profile_bloc.dart';
import 'package:resepkita_fe/feature/user/presentation/bloc/profile/user_profile_state.dart';
import 'user_profile_edit_page.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8DA06B),
      appBar: AppBar(
        title: const Text("Profile",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<UserProfileBloc, UserProfileState>(
        builder: (context, state) {
          if (state is UserProfileLoading) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.white));
          }

          if (state is UserProfileLoaded) {
            final user = state.user;

            return SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4)),
                      child: CircleAvatar(
                        radius: 80,
                        backgroundColor: const Color(0xFF6A7DA8),
                        backgroundImage: (user.imagePath != null &&
                                user.imagePath!.isNotEmpty)
                            ? NetworkImage(
                                "https://0517c70faaf5.ngrok-free.app/uploads/profile/${user.imagePath}")
                            : null,
                        child: (user.imagePath == null ||
                                user.imagePath!.isEmpty)
                            ? Text(
                                user.name.isNotEmpty
                                    ? user.name[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                    fontSize: 75, color: Colors.white),
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9CCBE),
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: const Color(0xFF4A90E2), width: 2),
                      ),
                      child: Column(
                        children: [
                          _buildDataRow("Nama Lengkap", user.name, Icons.person),
                          const SizedBox(height: 25),
                          _buildDataRow(
                              "Alamat Email", user.email, Icons.email),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Expanded(
                            child: _buildActionButton(Icons.edit, "Edit", () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => UserProfileEditPage(
                                        user: user,
                                      )));
                        })),
                        const SizedBox(width: 20),
                        Expanded(
                            child: _buildActionButton(
                                Icons.share, "Bagikan", () {})),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is UserProfileError) {
            return Center(
              child: Text("Gagal memuat data: ${state.message}",
                  style: const TextStyle(color: Colors.white)),
            );
          }

          return const Center(child: Text("Klik tombol untuk memuat data"));
        },
      ),
    );
  }

  Widget _buildDataRow(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black54)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(icon, color: Colors.black, size: 20),
              const SizedBox(width: 12),
              Expanded(
                  child: Text(value,
                      style: const TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.underline))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 5))
      ]),
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.black),
        label: Text(label,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0),
      ),
    );
  }
}