
import 'package:flutter/material.dart';
import '../../model/tugas.dart';

class TambahTugasLayar extends StatefulWidget {
  const TambahTugasLayar({super.key});

  @override
  State<TambahTugasLayar> createState() =>
      _TambahTugasLayarState();
}

class _TambahTugasLayarState
    extends State<TambahTugasLayar> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void simpanTugas() {
    if (_formKey.currentState!.validate()) {
      final judul = _judulController.text.trim();

      Navigator.pop(
        context,
        Tugas(judul),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul tugas',
                  border: OutlineInputBorder(),
                  hintText: 'Masukkan judul tugas',
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().length < 4) {
                    return 'Judul minimal 4 karakter.';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: simpanTugas,
                child: const Text('Simpan'),
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
