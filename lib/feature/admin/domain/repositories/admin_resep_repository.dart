
import '../entitas/resep_admin_entity.dart';


abstract class ResepRepository {
  List<Resep>getAllResep();
  void addResep(Resep resep);
  void updateResep(String namaResep,Resep resep);
  void deleteResep(String namaResep);
}