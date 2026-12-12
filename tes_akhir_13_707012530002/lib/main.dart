import 'package:flutter/material.dart';
import 'screens/halaman_daftar.dart';

void main() {
  runApp(const BandungAirWatchApp());
}

class BandungAirWatchApp extends StatelessWidget {
  const BandungAirWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bandung AirWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const HalamanDaftar(),
    );
  }
}