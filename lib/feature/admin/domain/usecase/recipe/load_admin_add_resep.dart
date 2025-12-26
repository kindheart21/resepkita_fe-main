


import '../../entitas/resep_admin_entity.dart';
import '../../repositories/admin_resep_repository.dart';


class AddResep {
final ResepRepository repository;
AddResep(this.repository);
void call(Resep resep) => repository.addResep(resep);
}