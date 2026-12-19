
class Tugas {
  final String judul;
  final bool selesai;
  final String? lampiran;

  const Tugas(
    this.judul, {
    this.selesai = false,
    this.lampiran,
  });

  Tugas ubahStatus() {
    return Tugas(
      judul,
      selesai: !selesai,
      lampiran: lampiran,
    );
  }
}
