class GelangLansia {
  final int id;
  final String deviceId;
  final String namaLansia;
  final int usia;
  final String lokasi;
  final double latitude;
  final double longitude;
  final double suhuTubuh;
  final String waktuUpdate;

  GelangLansia({
    required this.id,
    required this.deviceId,
    required this.namaLansia,
    required this.usia,
    required this.lokasi,
    required this.latitude,
    required this.longitude,
    required this.suhuTubuh,
    required this.waktuUpdate,
  });

  factory GelangLansia.fromJson(Map<String, dynamic> json) {
    // SOAL 1
    return GelangLansia(
      // TODO 1
      id: json['id'] as int? ?? 0,
      deviceId: json['device_id'] as String? ?? '-',

      // TODO 2
      namaLansia: json['nama_lansia'] as String? ?? 'Tanpa Nama',
      usia: json['usia'] as int? ?? 0,
      lokasi: json['lokasi'] as String? ?? '-',

      // TODO 3
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      suhuTubuh: (json['suhu_tubuh'] as num?)?.toDouble() ?? 0.0,
      waktuUpdate: json['waktu_update'] as String? ?? '-',
    );
  }

  Map<String, dynamic> toJson() {
    // SOAL 2
    // TODO 4
    return {
      'nama_lansia': namaLansia,
      'usia': usia,
      'lokasi': lokasi,
    };
  }
}