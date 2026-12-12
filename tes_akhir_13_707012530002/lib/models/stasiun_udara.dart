class StasiunUdara {
  final int id;
  final String stasiun;
  final String wilayah;
  final int ispu;
  final String kategori;
  final double suhu;
  final int kelembapan;
  final String rekomendasi;

  StasiunUdara({
    required this.id,
    required this.stasiun,
    required this.wilayah,
    required this.ispu,
    required this.kategori,
    required this.suhu,
    required this.kelembapan,
    required this.rekomendasi,
  });

  factory StasiunUdara.fromJson(Map<String, dynamic> json) {
    return StasiunUdara(
      id: json['id'] as int? ?? 0,
      stasiun: json['stasiun'] as String? ?? '-',
      wilayah: json['wilayah'] as String? ?? '-',
      ispu: (json['ispu'] as num?)?.toInt() ?? 0,
      kategori: json['kategori'] as String? ?? '-',
      suhu: (json['suhu'] as num?)?.toDouble() ?? 0.0,
      kelembapan: (json['kelembapan'] as num?)?.toInt() ?? 0,
      rekomendasi: json['rekomendasi'] as String? ?? '-',
    );
  }
}