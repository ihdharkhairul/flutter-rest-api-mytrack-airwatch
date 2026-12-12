import 'package:flutter/material.dart';
import '../models/gelang_lansia.dart';
import '../services/api_service.dart';
import 'halaman_detail_gelang.dart';
import 'halaman_login.dart';

class HalamanDashboard extends StatefulWidget {
  final String token;

  HalamanDashboard({
    required this.token,
  });

  @override
  _HalamanDashboardState createState() {
    return _HalamanDashboardState();
  }
}

class _HalamanDashboardState extends State<HalamanDashboard> {
  late Future<List<GelangLansia>> futureGelang;

  @override
  void initState() {
    super.initState();
    futureGelang = ApiService.getDaftarGelang(widget.token);
  }

  void muatUlangData() {
    setState(() {
      futureGelang = ApiService.getDaftarGelang(widget.token);
    });
  }

  void tampilkanDialogTambah() {
    final deviceIdController = TextEditingController();
    final namaController = TextEditingController();
    final usiaController = TextEditingController();
    final lokasiController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Tambah Device MyTrack'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: deviceIdController,
                  decoration: InputDecoration(
                    labelText: 'ID Perangkat',
                    hintText: 'Contoh: BRACELET-BDG-03',
                  ),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: namaController,
                  decoration: InputDecoration(
                    labelText: 'Nama Lansia',
                    hintText: 'Contoh: Ibu Rohana',
                  ),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: usiaController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Usia',
                    hintText: 'Contoh: 70',
                  ),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: lokasiController,
                  decoration: InputDecoration(
                    labelText: 'Alamat / Lokasi',
                    hintText: 'Contoh: Coblong, Bandung',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                final deviceId = deviceIdController.text.trim();
                final nama = namaController.text.trim();
                final usia = int.tryParse(usiaController.text.trim()) ?? 0;
                final lokasi = lokasiController.text.trim();

                if (deviceId.isEmpty || nama.isEmpty || usia <= 0 || lokasi.isEmpty) {
                  return;
                }

                Navigator.pop(context);
                try {
                  await ApiService.tambahGelang(widget.token, deviceId, nama, usia, lokasi);
                  muatUlangData();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Perangkat MyTrack berhasil didaftarkan'),
                        backgroundColor: Colors.teal,
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(e.toString().replaceAll('Exception: ', '')),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void logout() async {
    await ApiService.hapusToken();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return HalamanLogin();
          },
        ),
      );
    }
  }

  Widget buildDaftarGelang(AsyncSnapshot<List<GelangLansia>> snapshot) {
    // SOAL 8
    // TODO 21
    if (snapshot.connectionState == ConnectionState.waiting) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    // TODO 22
    if (snapshot.hasError) {
      return Center(
        child: Text('Gagal mengambil data dari server'),
      );
    }

    // TODO 23
    final data = snapshot.data ?? [];
    if (data.isEmpty) {
      return Center(
        child: Text('Belum ada data gelang yang terdaftar'),
      );
    }

    // TODO 24
    return ListView.separated(
      itemCount: data.length,
      separatorBuilder: (context, index) {
        return Divider();
      },
      itemBuilder: (context, index) {
        final item = data[index];
        return ListTile(
          title: Text(item.namaLansia),
          subtitle: Text('Suhu: ${item.suhuTubuh} °C | GPS: ${item.latitude}, ${item.longitude}'),
          trailing: Icon(Icons.chevron_right),
          onTap: () async {
            final hasil = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return HalamanDetailGelang(
                    gelang: item,
                    token: widget.token,
                  );
                },
              ),
            );
            if (hasil == true) {
              muatUlangData();
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Devices'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            tooltip: 'Segarkan Data',
            onPressed: () {
              muatUlangData();
            },
          ),
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Keluar',
            onPressed: () {
              logout();
            },
          ),
        ],
      ),
      body: FutureBuilder<List<GelangLansia>>(
        future: futureGelang,
        builder: (context, snapshot) {
          return buildDaftarGelang(snapshot);
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        tooltip: 'Tambah Device',
        onPressed: () {
          tampilkanDialogTambah();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
