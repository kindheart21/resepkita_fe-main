import '../entitas/kategori.dart';


abstract class KategoriRepository {
  Future<List<Kategori>> getAllKategori();
  Future<void> addKategori(Kategori kategori);
  Future<void> updateKategori(Kategori kategori);
  Future<void> deleteKategori(int id);
}