import 'package:flutter/material.dart';
import '../../../domain/entitas/kategori.dart';


class KategoriUpdatePage extends StatefulWidget {
  final Kategori kategori;

  const KategoriUpdatePage({super.key, required this.kategori});

  @override
  State<KategoriUpdatePage> createState() => _KategoriUpdatePageState();
}

class _KategoriUpdatePageState extends State<KategoriUpdatePage> {
  late TextEditingController _namaController;
  late TextEditingController _jumlahResepController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.kategori.nama);
    _jumlahResepController =
        TextEditingController(text: widget.kategori.jumlahResep.toString());
  }

  @override
  void dispose() {
    _namaController.dispose();
    _jumlahResepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B8E5C),
        elevation: 0,
        title: const Text(
          'Kategori Resep',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFFD4C4B0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Color(0xFFB8860B)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'cari judul resep',
                        hintStyle: TextStyle(color: Color(0xFFC9B8A3)),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: const Color(0xFFD4C4B0),
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: const Text(
              'Daftar Kategori',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: const Color(0xFFD4C4B0),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 80,
                            child: _buildHeaderCell('Gambar'),
                          ),
                          SizedBox(
                            width: 80,
                            child: _buildHeaderCell('Nama Resep'),
                          ),
                          SizedBox(
                            width: 80,
                            child: _buildHeaderCell('Jumlah\nResep'),
                          ),
                          SizedBox(
                            width: 50,
                            child: _buildHeaderCell('Urutan'),
                          ),
                          SizedBox(
                            width: 60,
                            child: _buildHeaderCell('Aksi'),
                          ),
                        ],
                      ),
                    ),
                    _buildTableRow('assets/images/ayam.png', 'Ayam', '200', '1'),
                    _buildTableRow('assets/images/kangkung.png', 'Kangkung', '450', '2'),
                    _buildTableRow('assets/images/jengkol.png', 'Jengkol', '100', '3'),
                    _buildTableRow('assets/images/mie.png', 'Mie', '342', '4'),
                    _buildTableRow('assets/images/jamur.png', 'Jamur', '812', '5'),
                    _buildTableRow('assets/images/nasi.png', 'Nasi', '423', '6'),
                    _buildTableRow('assets/images/tempe.png', 'Tempe', '55', '7'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9BBB83),
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Resep',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Kategori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Bahan',
          ),
        ],
        currentIndex: 1,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF6B8E5C),
        unselectedItemColor: Colors.grey,
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTableRow(
    String imagePath,
    String namaResep,
    String jumlahResep,
    String urutan,
  ) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              SizedBox(
                width: 80,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(
                width: 80,
                child: Text(
                  namaResep,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              SizedBox(
                width: 80,
                child: Text(
                  jumlahResep,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              SizedBox(
                width: 50,
                child: Text(
                  urutan,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              SizedBox(
                width: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9BBB83),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: const Text(
                        'Edit',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 114, 147, 212),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: const Text(
                        'Hapus',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: Color(0xFFE0D5C8)),
      ],
    );
  }
}