import '../models/kategori_model.dart';

abstract class KategoriDataSource {
  Future<List<KategoriModel>> getAllKategori();
  Future<void> addKategori(KategoriModel kategori);
  Future<void> updateKategori(KategoriModel kategori);
  Future<void> deleteKategori(int id);
}