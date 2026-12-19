
import 'package:flutter/material.dart';
import '../../model/tugas.dart';
import 'kartu_tugas.dart';

class KisiKartu extends StatelessWidget {
  final List<Tugas> daftar;
  final ValueChanged<int> onChanged;

  const KisiKartu({
    super.key,
    required this.daftar,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, batas) {
      debugPrint('Lebar: ${batas.maxWidth}');

        final jumlahKolom = batas.maxWidth >= 632 ? 2 : 1;

        return GridView.builder(
          itemCount: daftar.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: jumlahKolom,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 100,
          ),
          itemBuilder: (context, index) {
            return KartuTugas(
              tugas: daftar[index],
              onChanged: (_) => onChanged(index),
            );
          },
        );
      },
    );
  }
}
