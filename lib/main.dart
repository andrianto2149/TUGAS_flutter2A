
import 'package:flutter/material.dart';
import 'model/tugas.dart';
import 'data/tugas_contoh.dart';
import 'ui/widget/kisi_kartu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Daftar Tugas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const DaftarTugasLayar(),
    );
  }
}

class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key});

  @override
  State<DaftarTugasLayar> createState() =>
      _DaftarTugasLayarState();
}

class _DaftarTugasLayarState
    extends State<DaftarTugasLayar> {

  late List<Tugas> daftar;

  @override
  void initState() {
    super.initState();

    daftar = [
      ...tugasContoh,
      const Tugas(
        'Menyelesaikan laporan praktikum Flutter dan mengumpulkan hasilnya',
      ),
    ];
  }

  void ubahStatus(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: KisiKartu(
            daftar: daftar,
            onChanged: ubahStatus,
          ),
        ),
      ),
    );
  }
}
