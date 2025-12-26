import '../../entitas/kategori.dart';
import '../../repositories/kategori_repository.dart';


class AddKategori {
  final KategoriRepository repository;

  AddKategori(this.repository);

  Future<void> call(Kategori kategori) {
    return repository.addKategori(kategori);
  }
}