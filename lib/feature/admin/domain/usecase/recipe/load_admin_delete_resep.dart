

import '../../repositories/admin_resep_repository.dart';


class DeleteResep {
  final ResepRepository repository;
  DeleteResep(this.repository);

  void call(String namaResep)=>repository.deleteResep(namaResep);
}