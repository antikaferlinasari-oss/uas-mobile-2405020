class SuratModel {
  final String id;
  final String namaPemohon;
  final String kategori;
  final String deskripsi;
  final String status;
  final String tanggal;
  final int iconIndex;

  SuratModel({
    required this.id,
    required this.namaPemohon,
    required this.kategori,
    required this.deskripsi,
    this.status = 'Menunggu Verifikasi',
    required this.tanggal,
    this.iconIndex = 0,
  });

  SuratModel copyWith({
    String? id,
    String? namaPemohon,
    String? kategori,
    String? deskripsi,
    String? status,
    String? tanggal,
    int? iconIndex,
  }) {
    return SuratModel(
      id: id ?? this.id,
      namaPemohon: namaPemohon ?? this.namaPemohon,
      kategori: kategori ?? this.kategori,
      deskripsi: deskripsi ?? this.deskripsi,
      status: status ?? this.status,
      tanggal: tanggal ?? this.tanggal,
      iconIndex: iconIndex ?? this.iconIndex,
    );
  }
}