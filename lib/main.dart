
import 'package:flutter/material.dart';
import 'model/tugas.dart';
import 'data/tugas_contoh.dart';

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

  late List<Tugas> daftarTugas;

  @override
  void initState() {
    super.initState();
    daftarTugas = List.from(tugasContoh);
  }

  void ubahStatusTugas(int index) {
    setState(() {
      daftarTugas[index] =
          daftarTugas[index].ubahStatus();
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
      body: ListView.builder(
        itemCount: daftarTugas.length,
        itemBuilder: (context, index) {
          final tugas = daftarTugas[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: CheckboxListTile(
              title: Text(
                tugas.judul,
                style: TextStyle(
                  decoration: tugas.selesai
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              value: tugas.selesai,
              onChanged: (_) {
                ubahStatusTugas(index);
              },
            ),
          );
        },
      ),
    );
  }
}
