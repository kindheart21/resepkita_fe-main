import 'package:flutter/material.dart';
import 'kategori_add_page.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  final List<Map<String, dynamic>> resepList = [
    {
      'nama': 'Ayam',
      'jumlah': 200,
      'urutan': 1,
      'image': 'assets/images/ayam.png',
    },
    {
      'nama': 'Kangkung',
      'jumlah': 450,
      'urutan': 2,
      'image': 'assets/images/kangkung.png',
    },
    {
      'nama': 'Jengkol',
      'jumlah': 100,
      'urutan': 3,
      'image': 'assets/images/jengkol.png',
    },
    {
      'nama': 'Mie',
      'jumlah': 342,
      'urutan': 4,
      'image': 'assets/images/mie.png',
    },
    {
      'nama': 'Jamur',
      'jumlah': 812,
      'urutan': 5,
      'image': 'assets/images/jamur.png',
    },
    {
      'nama': 'Nasi',
      'jumlah': 423,
      'urutan': 6,
      'image': 'assets/images/nasi.png',
    },
    {
      'nama': 'Tempe',
      'jumlah': 55,
      'urutan': 7,
      'image': 'assets/images/tempe.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B8E5C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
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
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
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
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: _buildHeaderCell('Gambar'),
                          ),
                          Expanded(
                            flex: 1,
                            child: _buildHeaderCell('Nama Resep'),
                          ),
                          Expanded(
                            flex: 1,
                            child: _buildHeaderCell('Jumlah\nResep'),
                          ),
                          Expanded(
                            flex: 1,
                            child: _buildHeaderCell('Urutan'),
                          ),
                          Expanded(
                            flex: 1,
                            child: _buildHeaderCell('Aksi'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    ...resepList.map((resep) => _buildTableRow(resep)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9BBB83),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const KategoriAddPage()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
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
        unselectedItemColor: Colors.grey[600],
        selectedFontSize: 12,
        unselectedFontSize: 12,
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

  Widget _buildTableRow(Map<String, dynamic> resep) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.grey[300],
                      child: Image.asset(
                        resep['image'],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 24,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  resep['nama'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  resep['jumlah'].toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  resep['urutan'].toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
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
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Edit',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 104, 138, 173),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Hapus',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          color: Colors.white,
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: const Divider(
            height: 1,
            color: Color(0xFFE0D5C8),
          ),
        ),
      ],
    );
  }
}