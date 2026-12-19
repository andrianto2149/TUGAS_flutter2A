
import 'package:flutter/material.dart';
import '../../model/tugas.dart';

class DetailTugasLayar extends StatelessWidget {
  final Tugas tugas;

  const DetailTugasLayar({
    super.key,
    required this.tugas,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tugas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tugas.judul,
              style: Theme.of(context)
                  .textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            Text(
              tugas.selesai ? 'Selesai' : 'Belum selesai',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
            if (tugas.lampiran != null) ...[
              const SizedBox(height: 16),
              Text('Lampiran: ${tugas.lampiran}'),
            ],
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                icon: const Icon(Icons.delete),
                label: const Text('Hapus'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
