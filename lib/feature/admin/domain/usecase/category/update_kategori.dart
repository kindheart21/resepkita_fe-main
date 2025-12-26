import '../../entitas/kategori.dart';
import '../../repositories/kategori_repository.dart';


class UpdateKategori {
  final KategoriRepository repository;

  UpdateKategori(this.repository);

  Future<void> call(Kategori kategori) {
    return repository.updateKategori(kategori);
  }
}