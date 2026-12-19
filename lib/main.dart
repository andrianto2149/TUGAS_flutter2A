
import 'package:flutter/material.dart';
import 'model/tugas.dart';
import 'data/tugas_contoh.dart';
import 'ui/widget/kisi_kartu.dart';
import 'ui/layar/tambah_tugas_layar.dart';
import 'ui/layar/detail_tugas_layar.dart';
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
    daftar = List.from(tugasContoh);
  }

  void ubahStatus(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  Future<void> tambah() async {
    final tugasBaru = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(
        builder: (context) => const TambahTugasLayar(),
      ),
    );

    if (!mounted) return;

    if (tugasBaru != null) {
      setState(() {
        daftar.add(tugasBaru);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tugas ditambahkan.'),
        ),
      );
    }
  }

  Future<void> bukaDetail(int index) async {
  final hasil = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => DetailTugasLayar(
        tugas: daftar[index],
      ),
    ),
  );

  if (!mounted) return;

  if (hasil == true) {
    setState(() {
      daftar.removeAt(index);
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tugas Kuliah (${daftar.length})'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: KisiKartu(
            daftar: daftar,
            onChanged: ubahStatus,
            onDetail: bukaDetail,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}
