import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entitas/resep_admin_entity.dart';
import '../../bloc/recipe/resep_admin_bloc.dart';
import '../../bloc/recipe/resep_admin_event.dart';


class ResepAddPage extends StatelessWidget {
  ResepAddPage({super.key});

  final nama = TextEditingController();
  final pengunggah = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Resep")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nama, decoration: const InputDecoration(labelText: "Nama Resep")),
            TextField(controller: pengunggah, decoration: const InputDecoration(labelText: "Pengunggah")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<ResepBloc>().add(
                  AddResepEvent(
                    Resep(
                      namaResep: nama.text,
                      pengunggah: pengunggah.text,
                      status: "Publik",
                      tanggalUpload: DateTime.now(),
                    ),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
