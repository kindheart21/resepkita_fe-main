import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entitas/resep_admin_entity.dart';
import '../../bloc/recipe/resep_admin_bloc.dart';
import '../../bloc/recipe/resep_admin_event.dart';


class ResepUpdatePage extends StatelessWidget {
  final Resep resep;
  ResepUpdatePage({super.key, required this.resep});

  late final TextEditingController nama =
      TextEditingController(text: resep.namaResep);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Resep")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nama),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<ResepBloc>().add(
                  UpdateResepEvent(
                    resep.namaResep,
                    resep.copyWith(namaResep: nama.text),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
