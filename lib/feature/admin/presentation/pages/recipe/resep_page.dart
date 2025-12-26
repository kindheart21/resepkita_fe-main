import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entitas/resep_admin_entity.dart';
import '../../bloc/recipe/resep_admin_bloc.dart';
import '../../bloc/recipe/resep_admin_event.dart';
import '../../bloc/recipe/resep_admin_state.dart';


class ResepPage extends StatefulWidget {
  const ResepPage({super.key});

  @override
  State<ResepPage> createState() => _ResepPageState();
}

class _ResepPageState extends State<ResepPage> {
  String selectedFilter = 'semua';
  String searchQuery = '';
  int _bottomNavIndex = 0;

  

  @override
  void initState() {
    super.initState();
    context.read<ResepBloc>().add(LoadResepEvent());
  }

  List<Resep> _filtered(List<Resep> list) {
    var data = list;
    if (selectedFilter == 'lapor') {
      data = data.where((e) => e.status == 'Dilaporkan').toList();
    }
    if (searchQuery.isNotEmpty) {
      data = data
          .where((e) =>
              e.namaResep.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }
    return data;
  }

  String _fmt(DateTime d) =>
      "${d.day.toString().padLeft(2, '0')}/"
      "${d.month.toString().padLeft(2, '0')}/"
      "${d.year}";

  void _onMenuSelect(String value) {
    switch (value) {
      case 'resep':
        break;
      case 'kategori':
        Navigator.pushNamed(context, '/kategori');
        break;
      case 'bahan':
        Navigator.pushNamed(context, '/bahan');
        break;
      case 'logout':
        Navigator.pushReplacementNamed(context, '/login');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8DCC8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF9BB072),
        title: const Text('Manajemen Resep'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, '/resep'),
        ),
        actions: [
       PopupMenuButton<String>(
  icon: const Icon(Icons.more_vert),
  onSelected: (value) {
    _onMenuSelect(value);
  },
  itemBuilder: (context) => const [
    PopupMenuItem(
      value: 'resep',
      child: ListTile(
        leading: Icon(Icons.book),
        title: Text('Manajemen Resep'),
      ),
    ),
    PopupMenuItem(
      value: 'kategori',
      child: ListTile(
        leading: Icon(Icons.list),
        title: Text('Manajemen Kategori'),
      ),
    ),
    PopupMenuItem(
      value: 'bahan',
      child: ListTile(
        leading: Icon(Icons.folder),
        title: Text('Manajemen Bahan'),
      ),
    ),
    PopupMenuDivider(),
    PopupMenuItem(
      value: 'logout',
      child: ListTile(
        leading: Icon(Icons.logout),
        title: Text('Logout'),
      ),
    ),
  ],
),



        ],
      ),
      body: BlocBuilder<ResepBloc, ResepState>(
        builder: (context, state) {
          if (state is ResepLoading || state is ResepInit) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ResepLoaded) {
            final data = _filtered(state.resepList);
            return LayoutBuilder(
              builder: (context, c) {
                bool isDesktop = c.maxWidth >= 768;
                return Column(
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _searchBar(),
                    ),
                    const SizedBox(height: 16),
                    _filterSection(),
                    const SizedBox(height: 16),
                    Expanded(
                      child: isDesktop
                          ? _desktopTable(data)
                          : _mobileList(data),
                    ),
                  ],
                );
              },
            );
          }
          if (state is ResepError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _searchBar() {
    return TextField(
      onChanged: (v) => setState(() => searchQuery = v),
      decoration: InputDecoration(
        hintText: 'Cari judul resep',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _filterSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip('Semua Resep', selectedFilter == 'semua',
            () => setState(() => selectedFilter = 'semua')),
        const SizedBox(width: 12),
        _chip('Resep Dilaporkan', selectedFilter == 'lapor',
            () => setState(() => selectedFilter = 'lapor')),
      ],
    );
  }

  Widget _chip(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF9BB072) : const Color(0xFFD4C4B0),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text,
            style: TextStyle(color: active ? Colors.white : Colors.black)),
      ),
    );
  }

  Widget _mobileList(List<Resep> data) {
    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (_, i) {
        final r = data[i];
        final isHidden = r.status == 'Tersembunyi';
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.namaResep,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text('Pengunggah: ${r.pengunggah}'),
              Text('Tanggal: ${_fmt(r.tanggalUpload)}'),
              Text('Status: ${r.status}'),
              const SizedBox(height: 8),
              Row(
                children: [
                  _btn('Edit', const Color(0xFFA4C97D), () => _editDialog(r)),
                  const SizedBox(width: 6),
                  _btn(
                    isHidden ? 'Publikasikan' : 'Sembunyikan',
                    const Color(0xFFC4A080),
                    () => _toggleStatus(r),
                  ),
                  const SizedBox(width: 6),
                  _btn('Hapus', const Color(0xFF7D9FD4), () {
                    context.read<ResepBloc>().add(DeleteResepEvent(r.namaResep));
                  }),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _desktopTable(List<Resep> data) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 24,
        headingRowHeight: 50,
        dataRowHeight: 60,
        headingRowColor:
            MaterialStateColor.resolveWith((states) => Colors.grey.shade300),
        dataRowColor:
            MaterialStateColor.resolveWith((states) => Colors.grey.shade100),
        columns: const [
          DataColumn(label: Text('Resep', style: TextStyle(fontSize: 16))),
          DataColumn(label: Text('Pengunggah', style: TextStyle(fontSize: 16))),
          DataColumn(label: Text('Status', style: TextStyle(fontSize: 16))),
          DataColumn(label: Text('Tanggal', style: TextStyle(fontSize: 16))),
          DataColumn(label: Text('Aksi', style: TextStyle(fontSize: 16))),
        ],
        rows: data.map((r) {
          final isHidden = r.status == 'Tersembunyi';
          return DataRow(cells: [
            DataCell(Text(r.namaResep, style: const TextStyle(fontSize: 14))),
            DataCell(Text(r.pengunggah, style: const TextStyle(fontSize: 14))),
            DataCell(Text(r.status, style: const TextStyle(fontSize: 14))),
            DataCell(Text(_fmt(r.tanggalUpload),
                style: const TextStyle(fontSize: 14))),
            DataCell(Row(
              children: [
                _btn('Edit', const Color(0xFFA4C97D), () => _editDialog(r)),
                const SizedBox(width: 6),
                _btn(
                  isHidden ? 'Publikasikan' : 'Sembunyikan',
                  const Color(0xFFC4A080),
                  () => _toggleStatus(r),
                ),
                const SizedBox(width: 6),
                _btn('Hapus', const Color(0xFF7D9FD4), () {
                  context.read<ResepBloc>().add(DeleteResepEvent(r.namaResep));
                }),
              ],
            )),
          ]);
        }).toList(),
      ),
    );
  }

  Widget _btn(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration:
            BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        child: Text(text,
            style: const TextStyle(color: Colors.white, fontSize: 12)),
      ),
    );
  }

  void _toggleStatus(Resep r) {
    final updated = r.copyWith(
      status: r.status == 'Tersembunyi' ? 'Publik' : 'Tersembunyi',
    );
    context.read<ResepBloc>().add(UpdateResepEvent(r.namaResep, updated));
  }

  void _editDialog(Resep r) {
    final nama = TextEditingController(text: r.namaResep);
    final pengunggah = TextEditingController(text: r.pengunggah);
    DateTime selectedDate = r.tanggalUpload;
    String status = r.status;
    final tanggalController = TextEditingController(text: _fmt(selectedDate));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Resep'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nama, decoration: const InputDecoration(labelText: 'Nama Resep')),
            TextField(controller: pengunggah, decoration: const InputDecoration(labelText: 'Pengunggah')),
            TextField(
              controller: tanggalController,
              decoration: const InputDecoration(labelText: 'Tanggal Upload'),
              readOnly: true,
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (date != null) {
                  selectedDate = date;
                  tanggalController.text = _fmt(date);
                }
              },
            ),
            DropdownButtonFormField<String>(
              value: status,
              items: const [
                DropdownMenuItem(value: 'Publik', child: Text('Publik')),
                DropdownMenuItem(value: 'Tersembunyi', child: Text('Tersembunyi')),
                DropdownMenuItem(value: 'Dilaporkan', child: Text('Dilaporkan')),
              ],
              onChanged: (v) => status = v!,
              decoration: const InputDecoration(labelText: 'Status'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              final updated = r.copyWith(
                namaResep: nama.text,
                pengunggah: pengunggah.text,
                tanggalUpload: selectedDate,
                status: status,
              );
              context.read<ResepBloc>().add(UpdateResepEvent(r.namaResep, updated));
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
