class Resep {
  final String namaResep;
  final String pengunggah;
  final String status;
  final DateTime tanggalUpload;

  Resep({
    required this.namaResep,
    required this.pengunggah,
    required this.status,
    required this.tanggalUpload,
  });

  Resep copyWith({
  String?namaResep,
  String?pengunggah,
  String?status,
  DateTime?tanggalUpload,
  }){
    return Resep(
    namaResep:namaResep??this.namaResep, 
    pengunggah:pengunggah??this.pengunggah, 
    status: status??this.status,
    tanggalUpload: tanggalUpload??this.tanggalUpload,
     );
  }
}