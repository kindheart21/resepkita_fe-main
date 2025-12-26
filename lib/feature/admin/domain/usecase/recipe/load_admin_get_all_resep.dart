

import '../../entitas/resep_admin_entity.dart';
import '../../repositories/admin_resep_repository.dart';


class GetAllResep {
  final ResepRepository repository;
  GetAllResep(this.repository);

  List<Resep> call()=> repository.getAllResep();
}