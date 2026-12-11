import 'package:flutter/foundation.dart';

import '../modul_11_app.dart';
import '../data/sumber_tugas_berhalaman.dart';

class PengendaliHalaman extends ChangeNotifier {
  PengendaliHalaman(this._sumber, {this.ukuranHalaman = 20});

  final SumberTugasBerhalaman _sumber;
  final int ukuranHalaman;

  final List<TugasPerforma> _item = <TugasPerforma>[];
  bool _memuat = false;
  bool _adaBerikutnya = true;
  String? _galat;
  int _halamanBerikutnya = 1;
  bool _ditutup = false;

  List<TugasPerforma> get item => List<TugasPerforma>.unmodifiable(_item);
  bool get memuat => _memuat;
  bool get adaBerikutnya => _adaBerikutnya;
  String? get galat => _galat;

  Future<void> muatBerikutnya() async {
    if (_memuat || !_adaBerikutnya || _ditutup) return;
    _memuat = true;
    _galat = null;
    notifyListeners();

    try {
      final HalamanTugas hasil = await _sumber.ambil(
        halaman: _halamanBerikutnya,
        ukuran: ukuranHalaman,
      );
      if (_ditutup) return;
      _item.addAll(hasil.item);
      _adaBerikutnya = hasil.adaBerikutnya;
      _halamanBerikutnya++;
    } catch (e) {
      if (!_ditutup) {
        _galat = e.toString();
      }
    } finally {
      if (!_ditutup) {
        _memuat = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}