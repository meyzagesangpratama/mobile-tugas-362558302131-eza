import 'package:flutter/material.dart';

enum StatusTugas { aktif, selesai }

class TugasPerforma {
  TugasPerforma({
    required this.nomor,
    required this.mataKuliah,
    required this.status,
  }) : judul = 'Tugas praktikum ${nomor.toString().padLeft(4, '0')}',
       kunciPencarian =
           'tugas praktikum ${nomor.toString().padLeft(4, '0')} $mataKuliah'
               .toLowerCase();

  final int nomor;
  final String mataKuliah;
  final StatusTugas status;
  final String judul;
  final String kunciPencarian;

  bool get selesai => status == StatusTugas.selesai;
}

const List<String> _daftarMataKuliah = <String>[
  'Pemrograman Mobile',
  'Basis Data',
  'Jaringan Komputer',
  'Rekayasa Perangkat Lunak',
  'Sistem Operasi',
  'Kecerdasan Buatan',
  'Pemrograman Web',
  'Analisis dan Perancangan Sistem',
];

List<TugasPerforma> buatTugasContoh({int jumlah = 1000}) {
  return List<TugasPerforma>.generate(
    jumlah,
    (int index) => TugasPerforma(
      nomor: index + 1,
      mataKuliah: _daftarMataKuliah[index % _daftarMataKuliah.length],
      status: (index + 1) % 4 == 0 ? StatusTugas.selesai : StatusTugas.aktif,
    ),
    growable: false,
  );
}

class KriteriaFilter {
  const KriteriaFilter({this.kueri = '', this.status});

  final String kueri;
  final StatusTugas? status;

  KriteriaFilter salinDengan({
    String? kueri,
    StatusTugas? status,
    bool hapusStatus = false,
  }) {
    return KriteriaFilter(
      kueri: kueri ?? this.kueri,
      status: hapusStatus ? null : (status ?? this.status),
    );
  }
}

List<TugasPerforma> saringTugas(
  List<TugasPerforma> sumber,
  KriteriaFilter kriteria,
) {
  final String kueri = kriteria.kueri.trim().toLowerCase();
  return sumber
      .where((TugasPerforma tugas) {
        final bool cocokStatus =
            kriteria.status == null || tugas.status == kriteria.status;
        final bool cocokTeks =
            kueri.isEmpty || tugas.kunciPencarian.contains(kueri);
        return cocokStatus && cocokTeks;
      })
      .toList(growable: false);
}

class Modul11App extends StatelessWidget {
  const Modul11App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Modul 11 — Optimasi Daftar Tugas',
    theme: ThemeData(
      colorSchemeSeed: const Color(0xFF0E7490),
      useMaterial3: true,
    ),
    home: const LayarDaftarTugasPerforma(),
  );
}

class LayarDaftarTugasPerforma extends StatefulWidget {
  const LayarDaftarTugasPerforma({super.key});

  @override
  State<LayarDaftarTugasPerforma> createState() =>
      _LayarDaftarTugasPerformaState();
}

class _LayarDaftarTugasPerformaState extends State<LayarDaftarTugasPerforma> {
  final TextEditingController _pencarian = TextEditingController();
  final List<TugasPerforma> _semuaTugas = buatTugasContoh();
  KriteriaFilter _kriteria = const KriteriaFilter();

  @override
  void dispose() {
    _pencarian.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<TugasPerforma> hasil = saringTugas(_semuaTugas, _kriteria);
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              key: const ValueKey<String>('task-search'),
              controller: _pencarian,
              onChanged: (String value) => setState(
                () => _kriteria = _kriteria.salinDengan(kueri: value),
              ),
              decoration: const InputDecoration(
                labelText: 'Cari tugas atau mata kuliah',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: [
                _filterChip('Semua', null),
                _filterChip('Aktif', StatusTugas.aktif),
                _filterChip('Selesai', StatusTugas.selesai),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(
              'Menampilkan ${hasil.length} dari ${_semuaTugas.length} tugas',
              key: const ValueKey<String>('result-count'),
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const Center(child: Text('Tidak ada tugas yang cocok.'))
                : ListView.builder(
                    key: const ValueKey<String>('task-list'),
                    itemCount: hasil.length,
                    itemBuilder: (BuildContext context, int index) =>
                        _KartuTugas(tugas: hasil[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, StatusTugas? status) => FilterChip(
    label: Text(label),
    selected: _kriteria.status == status,
    onSelected: (_) => setState(
      () => _kriteria = status == null
          ? _kriteria.salinDengan(hapusStatus: true)
          : _kriteria.salinDengan(status: status),
    ),
  );
}

class _KartuTugas extends StatelessWidget {
  const _KartuTugas({required this.tugas});

  final TugasPerforma tugas;

  @override
  Widget build(BuildContext context) => Card(
    key: ValueKey<String>('task-card-${tugas.nomor}'),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
    child: ListTile(
      leading: const CircleAvatar(child: Icon(Icons.assignment_outlined)),
      title: Text(tugas.judul),
      subtitle: Text(tugas.mataKuliah),
      trailing: Text(tugas.selesai ? 'Selesai' : 'Aktif'),
    ),
  );
}