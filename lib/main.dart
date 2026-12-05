import 'package:material_ui/material_ui.dart';

void main() => runApp(const MaterialApp(home: LatihanPertama()));

/// Layar pertama: penghitung tugas selesai untuk memastikan toolchain
/// bekerja dan `setState` membangun ulang layar.
class LatihanPertama extends StatefulWidget {
  const LatihanPertama({super.key});

  @override
  State<LatihanPertama> createState() => _LatihanPertamaState();
}

class _LatihanPertamaState extends State<LatihanPertama> {
  int jumlah = 0;

  void _tambah() {
    setState(() {
      jumlah++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Ringkasan tugas',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text('Tugas selesai: $jumlah'),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              title: Text('Rancang layar daftar'),
              subtitle: Text('Contoh tugas dari proyek ini'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambah,
        tooltip: 'Tambah jumlah tugas selesai',
        child: const Icon(Icons.add),
      ),
    );
  }
}
