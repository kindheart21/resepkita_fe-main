import '../../domain/entitas/resep_admin_entity.dart';

import '../../domain/repositories/admin_resep_repository.dart';


class ResepRepositoryImpl extends ResepRepository {
  final List<Resep> _data = [
    Resep(namaResep: "Ayam Bakar",
     pengunggah: "dandelion01",
      status: "Publik",
       tanggalUpload: DateTime(07,11,2025),
       ),
       Resep(namaResep: "Nasi Goreng",
     pengunggah: "bundakita",
      status: "Publik",
       tanggalUpload: DateTime(25,11,2025),
       ),
        Resep(namaResep: "Baso Aci",
     pengunggah: "iniarjuna",
      status: "Dilaporkan",
       tanggalUpload: DateTime(02,12,2025),
       ),
        Resep(namaResep: "Cumi Asam Manis",
     pengunggah: "asmaraloka",
      status: "Dilaporkan",
       tanggalUpload: DateTime(02,12,2025),
       ),
        Resep(namaResep: "Cockies",
     pengunggah: "anak_mama",
      status: "Tersembunyi",
       tanggalUpload: DateTime(02,12,2025),
       ),
  ];

  @override
  List<Resep> getAllResep() => List.unmodifiable(_data);

  @override
  void addResep(Resep resep) {
    _data.add(resep);
  }

  @override
  void updateResep(String namaResep, Resep resep) {
    final index = _data.indexWhere((elemen) => elemen.namaResep == namaResep);
    if (index != -1) {
      _data[index] = resep;
    }
  }

  @override
  void deleteResep(String namaResep) {
    _data.removeWhere((element) => element.namaResep == namaResep);
  }
}
