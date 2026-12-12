import 'package:flutter/material.dart';
import '../models/gelang_lansia.dart';
import '../services/api_service.dart';

class HalamanDetailGelang extends StatefulWidget {
  final GelangLansia gelang;
  final String token;

  GelangLansia get dataGelang {
    return gelang;
  }

  HalamanDetailGelang({
    required this.gelang,
    required this.token,
  });

  @override
  _HalamanDetailGelangState createState() {
    return _HalamanDetailGelangState();
  }
}

class _HalamanDetailGelangState extends State<HalamanDetailGelang> {
  late GelangLansia gelangAktif;
  bool sedangProses = false;

  @override
  void initState() {
    super.initState();
    gelangAktif = widget.gelang;
  }

  void tampilkanDialogEdit() {
    final deviceIdController = TextEditingController(text: gelangAktif.deviceId);
    final namaController = TextEditingController(text: gelangAktif.namaLansia);
    final usiaController = TextEditingController(text: gelangAktif.usia.toString());
    final lokasiController = TextEditingController(text: gelangAktif.lokasi);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Data Device MyTrack'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: deviceIdController,
                  decoration: InputDecoration(labelText: 'ID Perangkat'),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: namaController,
                  decoration: InputDecoration(labelText: 'Nama Lansia'),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: usiaController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Usia (tahun)'),
                ),
                SizedBox(height: 12.0),
                TextField(
                  controller: lokasiController,
                  decoration: InputDecoration(labelText: 'Alamat / Lokasi'),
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
                final deviceIdBaru = deviceIdController.text.trim();
                final namaBaru = namaController.text.trim();
                final usiaBaru = int.tryParse(usiaController.text.trim()) ?? gelangAktif.usia;
                final lokasiBaru = lokasiController.text.trim();

                if (deviceIdBaru.isEmpty || namaBaru.isEmpty || lokasiBaru.isEmpty) {
                  return;
                }

                Navigator.pop(context);
                setState(() {
                  sedangProses = true;
                });

                try {
                  await ApiService.updateGelang(
                    widget.token,
                    gelangAktif.id,
                    deviceIdBaru,
                    namaBaru,
                    usiaBaru,
                    lokasiBaru,
                  );

                  setState(() {
                    gelangAktif = GelangLansia(
                      id: gelangAktif.id,
                      deviceId: deviceIdBaru,
                      namaLansia: namaBaru,
                      usia: usiaBaru,
                      lokasi: lokasiBaru,
                      latitude: gelangAktif.latitude,
                      longitude: gelangAktif.longitude,
                      suhuTubuh: gelangAktif.suhuTubuh,
                      waktuUpdate: 'Baru saja diperbarui',
                    );
                    sedangProses = false;
                  });

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Data berhasil diperbarui'),
                        backgroundColor: Colors.teal,
                      ),
                    );
                  }
                } catch (e) {
                  setState(() {
                    sedangProses = false;
                  });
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

  void konfirmasiHapus() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Konfirmasi Hapus'),
          content: Text('Yakin ingin menghapus perangkat ${gelangAktif.deviceId} (${gelangAktif.namaLansia})?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                Navigator.pop(context);
                setState(() {
                  sedangProses = true;
                });

                try {
                  await ApiService.hapusGelang(widget.token, gelangAktif.id);
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Perangkat berhasil dihapus'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context, true);
                  }
                } catch (e) {
                  setState(() {
                    sedangProses = false;
                  });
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
              child: Text('Hapus', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Device MyTrack'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            tooltip: 'Edit Data',
            onPressed: sedangProses ? null : () {
              tampilkanDialogEdit();
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            tooltip: 'Hapus Device',
            onPressed: sedangProses ? null : () {
              konfirmasiHapus();
            },
          ),
        ],
      ),
      body: sedangProses
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gelangAktif.namaLansia,
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal[900],
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    'ID Perangkat: ${gelangAktif.deviceId}',
                    style: TextStyle(color: Colors.grey[700], fontSize: 15.0),
                  ),
                  Divider(height: 32.0),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.cake, color: Colors.teal),
                    title: Text('Usia'),
                    subtitle: Text('${gelangAktif.usia} Tahun'),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.home, color: Colors.teal),
                    title: Text('Alamat Rumah'),
                    subtitle: Text(gelangAktif.lokasi),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.thermostat, color: Colors.orange),
                    title: Text('Suhu Tubuh'),
                    subtitle: Text('${gelangAktif.suhuTubuh} °C'),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.location_on, color: Colors.blue),
                    title: Text('Koordinat GPS'),
                    subtitle: Text('Lat: ${gelangAktif.latitude}\nLon: ${gelangAktif.longitude}'),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.access_time, color: Colors.grey),
                    title: Text('Status Sinkronisasi'),
                    subtitle: Text(gelangAktif.waktuUpdate),
                  ),
                ],
              ),
            ),
    );
  }
}
