class Kategori {
  final int? id;
  final String nama;
  final int jumlahResep;
  final int jumlahBahan;
  final String kode;
  final String status;

  Kategori({
    this.id,
    required this.nama,
    required this.jumlahResep,
    required this.jumlahBahan,
    required this.kode,
    required this.status,
  });

  Kategori copyWith({
    int? id,
    String? nama,
    int? jumlahResep,
    int? jumlahBahan,
    String? kode,
    String? status,
  }) {
    return Kategori(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      jumlahResep: jumlahResep ?? this.jumlahResep,
      jumlahBahan: jumlahBahan ?? this.jumlahBahan,
      kode: kode ?? this.kode,
      status: status ?? this.status,
    );
  }
}