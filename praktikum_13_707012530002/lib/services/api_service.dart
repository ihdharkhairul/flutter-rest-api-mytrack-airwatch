import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/gelang_lansia.dart';

class ApiService {
  static const String baseUrl = 'https://dppb-prak13.app.sikc.net/v1/soal';

  static Future<String> registerUser(String nama, String email, String password) async {
    // SOAL 3
    // TODO 5
    final url = Uri.parse('$baseUrl/auth/register');

    // TODO 6
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'nama': nama,
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    // TODO 7
    if (response.statusCode == 201) {
      return data['message'] ?? 'Registrasi berhasil';
    } else {
      throw Exception(data['message'] ?? 'Gagal melakukan registrasi');
    }
  }

  static Future<String> loginUser(String email, String password) async {
    // SOAL 4
    final url = Uri.parse('$baseUrl/auth/login');

    // TODO 8
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    // TODO 9
    if (response.statusCode == 200) {
      // TODO 10
      return data['token'];
    } else {
      throw Exception(data['message'] ?? 'Email atau password salah');
    }
  }

  // SOAL 5
  // TODO 11
  static Future<void> simpanToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // TODO 12
  static Future<String?> ambilToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // TODO 13
  static Future<void> hapusToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  static Future<List<GelangLansia>> getDaftarGelang(String token) async {
    // SOAL 6
    final url = Uri.parse('$baseUrl/gelang');

    // TODO 14 & TODO 15
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      // TODO 16
      final List<dynamic> listJson = jsonDecode(response.body);
      final List<GelangLansia> listGelang = [];

      // TODO 17
      for (var item in listJson) {
        listGelang.add(GelangLansia.fromJson(item));
      }
      return listGelang;
    } else {
      throw Exception('Gagal mengambil data gelang (Kode ${response.statusCode})');
    }
  }

  static Future<void> tambahGelang(String token, String deviceId, String nama, int usia, String lokasi) async {
    // SOAL 7
    final url = Uri.parse('$baseUrl/gelang');

    // TODO 18
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      // TODO 19
      body: jsonEncode({
        'device_id': deviceId,
        'nama_lansia': nama,
        'usia': usia,
        'lokasi': lokasi,
      }),
    );

    // TODO 20
    if (response.statusCode != 201) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Gagal menambahkan gelang');
    }
  }

  static Future<void> updateGelang(String token, int id, String deviceId, String nama, int usia, String lokasi) async {
    final url = Uri.parse('$baseUrl/gelang?id=$id');
    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'device_id': deviceId,
        'nama_lansia': nama,
        'usia': usia,
        'lokasi': lokasi,
      }),
    );

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Gagal memperbarui gelang');
    }
  }

  static Future<void> hapusGelang(String token, int id) async {
    final url = Uri.parse('$baseUrl/gelang?id=$id');
    final response = await http.delete(
      url,
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Gagal menghapus gelang');
    }
  }
}