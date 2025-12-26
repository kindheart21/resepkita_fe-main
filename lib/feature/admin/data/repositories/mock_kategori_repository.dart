import '../../domain/entitas/kategori.dart';
import '../../domain/repositories/kategori_repository.dart';

class MockKategoriRepository implements KategoriRepository {
  final List<Kategori> _kategoriList = [
    Kategori(
      id: 1,
      nama: 'Ayam',
      jumlahResep: 200,
      jumlahBahan: 1,
      kode: 'E44',
      status: 'Nosta', 
    ),
    Kategori(
      id: 2,
      nama: 'Gamber',
      jumlahResep: 460,
      jumlahBahan: 2,
      kode: 'E44',
      status: 'Nosta',
    ),
    Kategori(
      id: 3,
      nama: 'Nona Resep',
      jumlahResep: 100,
      jumlahBahan: 3,
      kode: 'E44',
      status: 'Nosta',
    ),
    Kategori(
      id: 4,
      nama: 'Amtibh Resep',
      jumlahResep: 342,
      jumlahBahan: 4,
      kode: 'E44',
      status: 'Nosta',
    ),
    Kategori(
      id: 5,
      nama: 'Uurden',
      jumlahResep: 912,
      jumlahBahan: 5,
      kode: 'E44',
      status: 'Nosta',
    ),
    Kategori(
      id: 6,
      nama: 'Abd',
      jumlahResep: 423,
      jumlahBahan: 6,
      kode: 'E44',
      status: 'Nosta',
    ),
    Kategori(
      id: 7,
      nama: 'Karajkunji',
      jumlahResep: 55,
      jumlahBahan: 7,
      kode: 'E44',
      status: 'Nosta',
    ),
  ];

  @override
  Future<List<Kategori>> getAllKategori() async {
    await Future.delayed(const Duration(seconds: 1));
    return List<Kategori>.from(_kategoriList);
  }

  @override
  Future<void> addKategori(Kategori kategori) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newKategori = kategori.copyWith(id: _kategoriList.length + 1);
    _kategoriList.add(newKategori);
  }

  @override
  Future<void> updateKategori(Kategori kategori) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _kategoriList.indexWhere((k) => k.id == kategori.id);
    if (index != -1) {
      _kategoriList[index] = kategori;
    }
  }

  @override
  Future<void> deleteKategori(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _kategoriList.removeWhere((k) => k.id == id);
  }
}