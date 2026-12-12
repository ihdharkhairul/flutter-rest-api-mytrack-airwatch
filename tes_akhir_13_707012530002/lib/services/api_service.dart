import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/stasiun_udara.dart';

class ApiService {
  static const String url = 'https://dppb-prak13.app.sikc.net/v1/ta/air-quality';

  static Future<List<StasiunUdara>> ambilDaftarStasiun() async {
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Accept': 'application/json',
      },  
    );

    if (response.statusCode == 200) {
      final List<dynamic> listJson = jsonDecode(response.body);
      final List<StasiunUdara> hasil = [];
      for (var item in listJson) {
        hasil.add(StasiunUdara.fromJson(item));
      }
      return hasil;
    } else {
      throw Exception('Gagal memuat data stasiun (Kode ${response.statusCode})');
    }
  }
}