

import '../../entitas/resep_admin_entity.dart';
import '../../repositories/admin_resep_repository.dart';


class UpdateResep {
  final ResepRepository repository;
  UpdateResep(this.repository);

  void call(String namaResep, Resep resep)=>
  repository.updateResep(namaResep, resep);
}