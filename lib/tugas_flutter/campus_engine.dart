import 'dart:async';


class MataKuliah {
  String kode;
  String nama;
  String hari;
  int jamMulai; 
  int sks;
  double? nilaiAkhir; 

  MataKuliah({
    required this.kode,
    required this.nama,
    required this.hari,
    required this.jamMulai,
    required this.sks,
    this.nilaiAkhir,
  });

  @override
  String toString() {
    final statusNilai = nilaiAkhir != null ? nilaiAkhir.toString() : 'Belum Keluar';
    return '$kode - $nama ($sks SKS) | Hari: $hari, Jam: $jamMulai:00 | Nilai: $statusNilai';
  }
}

class TugasKuliah {
  final String id;
  final String judul;
  final String kodeMk;
  final int prioritas; 
  final bool isSelesai;

  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.kodeMk,
    required this.prioritas,
    this.isSelesai = false,
  });

  TugasKuliah copyWith({
    String? id,
    String? judul,
    String? kodeMk,
    int? prioritas,
    bool? isSelesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      kodeMk: kodeMk ?? this.kodeMk,
      prioritas: prioritas ?? this.prioritas,
      isSelesai: isSelesai ?? this.isSelesai,
    );
  }

  String get teksPrioritas {
    switch (prioritas) {
      case 1:
        return 'Tinggi';
      case 2:
        return 'Sedang';
      case 3:
        return 'Rendah';
      default:
        return 'Tidak Diketahui';
    }
  }

  @override
  String toString() {
    final status = isSelesai ? 'DONE' : 'PENDING';
    return '[$status] [$id] $judul (MK: $kodeMk) - Prioritas: $teksPrioritas ($prioritas)';
  }
}


Future<List<MataKuliah>> fetchKrsServer() async {
  await Future.delayed(const Duration(seconds: 1));
  return [
    MataKuliah(
      kode: 'IF101',
      nama: 'Pemrograman Dart & Flutter',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 4.0, 
    ),
    MataKuliah(
      kode: 'IF102',
      nama: 'Basis Data Lanjut',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 3.5, 
    ),
    MataKuliah(
      kode: 'IF103',
      nama: 'Algoritma & Struktur Data',
      hari: 'Selasa',
      jamMulai: 10,
      sks: 4,
      nilaiAkhir: 3.0, 
    ),
    MataKuliah(
      kode: 'IF104',
      nama: 'Proyek Perangkat Lunak',
      hari: 'Rabu',
      jamMulai: 13,
      sks: 2,
      nilaiAkhir: null, 
    ),
  ];
}

Future<List<TugasKuliah>> fetchTugasServer({bool gagal = false}) async {
  await Future.delayed(const Duration(milliseconds: 1500));
  if (gagal) {
    throw Exception('Gagal terhubung ke server tugas! Koneksi terputus.');
  }
  return const [
    TugasKuliah(
      id: 'TUGAS-01',
      judul: 'Membuat Counter App Flutter',
      kodeMk: 'IF101',
      prioritas: 3, 
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'TUGAS-02',
      judul: 'Desain ERD Database Kampus',
      kodeMk: 'IF102',
      prioritas: 1, 
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'TUGAS-03',
      judul: 'Implementasi Sorting & Searching',
      kodeMk: 'IF103',
      prioritas: 2, 
      isSelesai: true,
    ),
    TugasKuliah(
      id: 'TUGAS-04',
      judul: 'Spesifikasi Sistem CampusEngine',
      kodeMk: 'IF104',
      prioritas: 1, 
      isSelesai: false,
    ),
  ];
}


class CampusEngine {
  List<MataKuliah> _krs = [];
  List<TugasKuliah> _tugas = [];

  List<MataKuliah> get krs => List.unmodifiable(_krs);
  List<TugasKuliah> get tugas => List.unmodifiable(_tugas);

  Future<void> inisialisasiData({bool simulasiGagal = false}) async {
    print('🔄 Sedang mengambil data dari server secara paralel...');
    try {
      final results = await Future.wait([
        fetchKrsServer(),
        fetchTugasServer(gagal: simulasiGagal),
      ]);

      _krs = results[0] as List<MataKuliah>;
      _tugas = results[1] as List<TugasKuliah>;

      print('✅ Inisialisasi data berhasil dimuat!');
    } catch (e) {
      print('❌ Terjadi Error saat inisialisasi data: $e');
    }
  }

  List<String> cekJadwalBentrok() {
    List<String> pesanBentrok = [];
    for (int i = 0; i < _krs.length; i++) {
      for (int j = i + 1; j < _krs.length; j++) {
        if (_krs[i].hari.toLowerCase() == _krs[j].hari.toLowerCase() &&
            _krs[i].jamMulai == _krs[j].jamMulai) {
          pesanBentrok.add(
            '⚠️ Bentrok pada hari ${_krs[i].hari} jam ${_krs[i].jamMulai}:00 WIB '
            'antara ${_krs[i].nama} (${_krs[i].kode}) dan ${_krs[j].nama} (${_krs[j].kode})',
          );
        }
      }
    }
    return pesanBentrok;
  }

  double hitungIpk() {
    final matkulDinilai = _krs.where((m) => m.nilaiAkhir != null).toList();

    if (matkulDinilai.isEmpty) return 0.0;

    final totalSks = matkulDinilai.fold<int>(0, (sum, m) => sum + m.sks);
    if (totalSks == 0) return 0.0;

    final totalBobotSks = matkulDinilai.fold<double>(
      0.0,
      (sum, m) => sum + (m.sks * m.nilaiAkhir!),
    );

    return totalBobotSks / totalSks;
  }


void tandaiTugasSelesai(String id) {
  final index = _tugas.indexWhere((t) => t.id == id);

  if (index != -1) {
    final tugasLama = _tugas[index];

    final tugasBaru = tugasLama.copyWith(
      isSelesai: true,
    );

    final daftarTugasBaru = List<TugasKuliah>.from(_tugas);

    daftarTugasBaru[index] = tugasBaru;

    _tugas = List.unmodifiable(daftarTugasBaru);

    print('Status tugas "$id" berhasil diperbarui menjadi SELESAI.');
  } else {
    print('Tugas dengan ID "$id" tidak ditemukan.');
  }
}


  List<TugasKuliah> tugasBelumSelesaiTerurut() {
    final belumSelesai = _tugas.where((t) => !t.isSelesai).toList();
    belumSelesai.sort((a, b) => a.prioritas.compareTo(b.prioritas));
    return belumSelesai;
  }
}


void main() async {
  print('====================================================');
  print('       DEMO SISTEM KAMPUS (CAMPUS ENGINE)           ');
  print('====================================================\n');

  final engine = CampusEngine();

  print('ERROR HANDLING (KONEKSI GAGAL)');
  await engine.inisialisasiData(simulasiGagal: true);
  print('');

  print('INISIALISASI DATA KAMPUS (SUCCESS)');
  await engine.inisialisasiData(simulasiGagal: false);
  print('');

  print('DAFTAR KRS DILAPORKAN');
  for (var mk in engine.krs) {
    print('- $mk');
  }
  print('');

  print('DETEKSI JADWAL BENTROK');
  final bentrok = engine.cekJadwalBentrok();
  if (bentrok.isEmpty) {
    print('Tidak ada jadwal yang bentrok.');
  } else {
    for (var pesan in bentrok) {
      print(pesan);
    }
  }
  print('');

  print('PERHITUNGAN IPK');
  final ipk = engine.hitungIpk();
  print('IPK Mahasiswa saat ini: ${ipk.toStringAsFixed(2)}');
  print('');

  print('TUGAS BELUM SELESAI (TERURUT PRIORITAS 1 -> 3)');
  var daftarTugas = engine.tugasBelumSelesaiTerurut();
  for (var t in daftarTugas) {
    print('- $t');
  }
  print('');

  print('TANDAI TUGAS "TUGAS-02" SEBAGAI SELESAI');
  engine.tandaiTugasSelesai('TUGAS-02');
  print('');

  print('DAFTAR TUGAS BELUM SELESAI SETELAH UPDATE');
  daftarTugas = engine.tugasBelumSelesaiTerurut();
  for (var t in daftarTugas) {
    print('- $t');
  }
  print('');

  print('====================================================');
  print('       PENGUJIAN CAMPUS ENGINE SELESAI             ');
  print('====================================================');
}