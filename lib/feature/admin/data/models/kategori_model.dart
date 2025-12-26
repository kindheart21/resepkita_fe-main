class KategoriModel {
  final int? id;
  final String nama;
  final int jumlahResep;
  final int jumlahBahan;
  final String kode;
  final String status;

  KategoriModel({
    this.id,
    required this.nama,
    required this.jumlahResep,
    required this.jumlahBahan,
    required this.kode,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'jumlahResep': jumlahResep,
      'jumlahBahan': jumlahBahan,
      'kode': kode,
      'status': status,
    };
  }

  factory KategoriModel.fromJson(Map<String, dynamic> json) {
    return KategoriModel(
      id: json['id'],
      nama: json['nama'],
      jumlahResep: json['jumlahResep'],
      jumlahBahan: json['jumlahBahan'],
      kode: json['kode'],
      status: json['status'],
    );
  }
}