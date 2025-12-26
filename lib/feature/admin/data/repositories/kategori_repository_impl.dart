import '../../domain/entitas/kategori.dart';
import '../../domain/repositories/kategori_repository.dart';
import '../data_source/kategori_datasource.dart';
import '../models/kategori_model.dart';

class KategoriRepositoryImpl implements KategoriRepository {
  final KategoriDataSource dataSource;

  KategoriRepositoryImpl(this.dataSource);

  @override
  Future<List<Kategori>> getAllKategori() async {
    final models = await dataSource.getAllKategori();
    return models.map((model) => Kategori(
      id: model.id,
      nama: model.nama,
      jumlahResep: model.jumlahResep,
      jumlahBahan: model.jumlahBahan,
      kode: model.kode,
      status: model.status,
    )).toList();
  }

  @override
  Future<void> addKategori(Kategori kategori) async {
    final model = KategoriModel(
      nama: kategori.nama,
      jumlahResep: kategori.jumlahResep,
      jumlahBahan: kategori.jumlahBahan,
      kode: kategori.kode,
      status: kategori.status,
    );
    await dataSource.addKategori(model);
  }

  @override
  Future<void> updateKategori(Kategori kategori) async {
    final model = KategoriModel(
      id: kategori.id,
      nama: kategori.nama,
      jumlahResep: kategori.jumlahResep,
      jumlahBahan: kategori.jumlahBahan,
      kode: kategori.kode,
      status: kategori.status,
    );
    await dataSource.updateKategori(model);
  }

  @override
  Future<void> deleteKategori(int id) async {
    await dataSource.deleteKategori(id);
  }
}