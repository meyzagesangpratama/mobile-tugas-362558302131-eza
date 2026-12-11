import '../../../modul_11/modul_11_app.dart';

class HalamanTugas {
  const HalamanTugas({required this.item, required this.adaBerikutnya});

  final List<TugasPerforma> item;
  final bool adaBerikutnya;
}

abstract interface class SumberTugasBerhalaman {
  Future<HalamanTugas> ambil({required int halaman, required int ukuran});
}

class SumberTugasSimulasi implements SumberTugasBerhalaman {
  SumberTugasSimulasi({
    int total = 1000,
    this.jeda = const Duration(milliseconds: 300),
    this.gagalPadaHalaman = const <int>{},
  }) : _semua = buatTugasContoh(jumlah: total);

  final Duration jeda;
  final Set<int> gagalPadaHalaman;
  final List<TugasPerforma> _semua;

  @override
  Future<HalamanTugas> ambil({
    required int halaman,
    required int ukuran,
  }) async {
    if (jeda > Duration.zero) {
      await Future<void>.delayed(jeda);
    }
    if (gagalPadaHalaman.contains(halaman)) {
      throw StateError('Gagal memuat halaman $halaman');
    }
    final int mulai = (halaman - 1) * ukuran;
    if (mulai >= _semua.length) {
      return const HalamanTugas(item: <TugasPerforma>[], adaBerikutnya: false);
    }
    final int akhir = (mulai + ukuran).clamp(0, _semua.length);
    return HalamanTugas(
      item: _semua.sublist(mulai, akhir),
      adaBerikutnya: akhir < _semua.length,
    );
  }
}