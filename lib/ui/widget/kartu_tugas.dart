
import 'package:flutter/material.dart';
import '../../model/tugas.dart';

class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final ValueChanged<bool?> onChanged;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Checkbox(
              value: tugas.selesai,
              onChanged: onChanged,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                tugas.judul,
                style: TextStyle(
                  fontSize: 15,
                  decoration: tugas.selesai
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
