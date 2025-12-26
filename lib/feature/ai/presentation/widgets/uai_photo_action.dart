import 'package:flutter/material.dart';

class UaiPhotoAction extends StatelessWidget {
  final VoidCallback onClose;
  const UaiPhotoAction({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
        decoration: const BoxDecoration(
          color: Color(0xFF9CB178),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Tambah Foto'),
              onTap: onClose,
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Ambil Foto'),
              onTap: onClose,
            ),
          ],
        ),
      ),
    );
  }
}
