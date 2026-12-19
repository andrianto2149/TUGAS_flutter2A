class Tugas {
  final String judul;
  final bool selesai;
  final String? lampiran;

  const Tugas(this.judul, {this.selesai = false, this.lampiran});

  /// Mengembalikan salinan dengan status selesai yang berlawanan.
  Tugas ubahStatus() => Tugas(judul, selesai: !selesai, lampiran: lampiran);
}