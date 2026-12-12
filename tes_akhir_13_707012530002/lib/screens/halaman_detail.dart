import 'package:flutter/material.dart';
import '../models/stasiun_udara.dart';

class HalamanDetail extends StatelessWidget {
  final StasiunUdara stasiun;

  const HalamanDetail({super.key, required this.stasiun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(stasiun.stasiun),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stasiun.stasiun,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text('Wilayah: ${stasiun.wilayah}'),
                const Divider(height: 28),
                Text('Nilai ISPU: ${stasiun.ispu} (${stasiun.kategori})'),
                const SizedBox(height: 6),
                Text('Suhu: ${stasiun.suhu} C | Kelembapan: ${stasiun.kelembapan}%'),
                const SizedBox(height: 16),
                const Text(
                  'Rekomendasi:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(stasiun.rekomendasi),
              ],
            ),
          ),
        ),
      ),
    );
  }
}