// ============================================================================ // TUGAS 1: DART FUNDAMENTAL - CAMPUS ENGINE // File: lib/fundamental/campus\_engine.dart // Mengimplementasikan OOP, Sound Null Safety, Collection, Immutability, &amp; Async // ============================================================================ import 'dart:async'; // ============================================================================ // 1\. MODEL OOP &amp; SOUND NULL SAFETY // ============================================================================ /// Model MataKuliah dengan field biasa dan field nullable (nilaiAkhir) class MataKuliah { String kode; String nama; String hari; int jamMulai; // Contoh: 8 berarti jam 08:00 int sks; double? nilaiAkhir; // Nullable — null jika nilai belum keluar MataKuliah({ required this.kode, required this.nama, required this.hari, required this.jamMulai, required this.sks, this.nilaiAkhir, }); @override String toString() { final statusNilai = nilaiAkhir != null ? nilaiAkhir.toString() : 'Belum Keluar'; return '$kode - $nama ($sks SKS) | Hari: $hari, Jam: $jamMulai:00 | Nilai: $statusNilai'; } } /// Model TugasKuliah yang Immutable (semua field final) dengan method copyWith class TugasKuliah { final String id; final String judul; final String kodeMk; final int prioritas; // 1 = Tinggi, 2 = Sedang, 3 = Rendah final bool isSelesai; const TugasKuliah({ required this.id, required this.judul, required this.kodeMk, required this.prioritas, this.isSelesai = false, }); /// Method copyWith untuk mengembalikan instance baru dengan field yang diperbarui TugasKuliah copyWith({ String? id, String? judul, String? kodeMk, int? prioritas, bool? isSelesai, }) { return TugasKuliah( id: id ?? this.id, judul: judul ?? this.judul, kodeMk: kodeMk ?? this.kodeMk, prioritas: prioritas ?? this.prioritas, isSelesai: isSelesai ?? this.isSelesai, ); } String get teksPrioritas { switch (prioritas) { case 1: return 'Tinggi'; case 2: return 'Sedang'; case 3: return 'Rendah'; default: return 'Tidak Diketahui'; } } @override String toString() { final status = isSelesai ? 'DONE' : 'PENDING'; return '[$status] [$id] $judul (MK: $kodeMk) - Prioritas: $teksPrioritas ($prioritas)'; } } // ============================================================================ // 2\. FUNGSI ASYNCHRONOUS SERVER (MOCK API) // ============================================================================ /// Mengambil data KRS dari server (delay 1 detik) Future// ============================================================================
// TUGAS 1: DART FUNDAMENTAL - CAMPUS ENGINE
// File: lib/fundamental/campus_engine.dart
// Mengimplementasikan OOP, Sound Null Safety, Collection, Immutability, & Async
// ============================================================================

import 'dart:async';

// ============================================================================
// 1. MODEL OOP & SOUND NULL SAFETY
// ============================================================================

/// Model MataKuliah dengan field biasa dan field nullable (nilaiAkhir)
class MataKuliah {
  String kode;
  String nama;
  String hari;
  int jamMulai; // Contoh: 8 berarti jam 08:00
  int sks;
  double? nilaiAkhir; // Nullable — null jika nilai belum keluar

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

/// Model TugasKuliah yang Immutable (semua field final) dengan method copyWith
class TugasKuliah {
  final String id;
  final String judul;
  final String kodeMk;
  final int prioritas; // 1 = Tinggi, 2 = Sedang, 3 = Rendah
  final bool isSelesai;

  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.kodeMk,
    required this.prioritas,
    this.isSelesai = false,
  });

  /// Method copyWith untuk mengembalikan instance baru dengan field yang diperbarui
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

// ============================================================================
// 2. FUNGSI ASYNCHRONOUS SERVER (MOCK API)
// ============================================================================

/// Mengambil data KRS dari server (delay 1 detik)
Future<List<MataKuliah>> fetchKrsServer() async {
  await Future.delayed(const Duration(seconds: 1));
  return [
    MataKuliah(
      kode: 'IF101',
      nama: 'Pemrograman Dart & Flutter',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 4.0, // Nilai A
    ),
    MataKuliah(
      kode: 'IF102',
      nama: 'Basis Data Lanjut',
      hari: 'Senin',
      jamMulai: 8, // BENTROK: Hari Senin jam 8 dengan IF101
      sks: 3,
      nilaiAkhir: 3.5, // Nilai B+
    ),
    MataKuliah(
      kode: 'IF103',
      nama: 'Algoritma & Struktur Data',
      hari: 'Selasa',
      jamMulai: 10,
      sks: 4,
      nilaiAkhir: 3.0, // Nilai B
    ),
    MataKuliah(
      kode: 'IF104',
      nama: 'Proyek Perangkat Lunak',
      hari: 'Rabu',
      jamMulai: 13,
      sks: 2,
      nilaiAkhir: null, // Belum ada nilai (null)
    ),
  ];
}

/// Mengambil data Tugas dari server (delay 1,5 detik)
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
      prioritas: 3, // Rendah
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'TUGAS-02',
      judul: 'Desain ERD Database Kampus',
      kodeMk: 'IF102',
      prioritas: 1, // Tinggi
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'TUGAS-03',
      judul: 'Implementasi Sorting & Searching',
      kodeMk: 'IF103',
      prioritas: 2, // Sedang
      isSelesai: true,
    ),
    TugasKuliah(
      id: 'TUGAS-04',
      judul: 'Spesifikasi Sistem CampusEngine',
      kodeMk: 'IF104',
      prioritas: 1, // Tinggi
      isSelesai: false,
    ),
  ];
}

// ============================================================================
// 3. LOGIKA COLLECTION & ENGINE (CampusEngine)
// ============================================================================

class CampusEngine {
  // Field private (_) untuk enkapsulasi
  List<MataKuliah> _krs = [];
  List<TugasKuliah> _tugas = [];

  // Getter publik
  List<MataKuliah> get krs => List.unmodifiable(_krs);
  List<TugasKuliah> get tugas => List.unmodifiable(_tugas);

  /// Menginisialisasi data server secara paralel menggunakan Future.wait()
  Future<void> inisialisasiData({bool simulasiGagal = false}) async {
    print('🔄 Sedang mengambil data dari server secara paralel...');
    try {
      // Menjalankan fetchKrsServer & fetchTugasServer bersamaan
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

  /// Mendeteksi jika ada 2 mata kuliah dengan hari dan jamMulai yang sama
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

  /// Menghitung IPK berdasarkan rata-rata tertimbang (sks * nilai) / totalSks
  /// Hanya menghitung matkul dengan nilaiAkhir != null
  double hitungIpk() {
    // Filter matkul yang nilainya tidak null
    final matkulDinilai = _krs.where((m) => m.nilaiAkhir != null).toList();

    // Mencegah pembagian dengan nol jika tidak ada matkul yang dinilai
    if (matkulDinilai.isEmpty) return 0.0;

    // Hitung total SKS menggunakan fold()
    final totalSks = matkulDinilai.fold<int>(0, (sum, m) => sum + m.sks);
    if (totalSks == 0) return 0.0;

    // Hitung total bobot (SKS * Nilai) menggunakan fold()
    final totalBobotSks = matkulDinilai.fold<double>(
      0.0,
      (sum, m) => sum + (m.sks * m.nilaiAkhir!),
    );

    return totalBobotSks / totalSks;
  }

  /// Menandai tugas selesai menggunakan copyWith (tanpa mutasi langsung)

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


  /// Filter tugas yang isSelesai == false, lalu diurutkan dari prioritas 1 (Tinggi) ke 3 (Rendah)
  List<TugasKuliah> tugasBelumSelesaiTerurut() {
    final belumSelesai = _tugas.where((t) => !t.isSelesai).toList();
    // Sort dari prioritas terkecil (1) ke terbesar (3)
    belumSelesai.sort((a, b) => a.prioritas.compareTo(b.prioritas));
    return belumSelesai;
  }
}

// ============================================================================
// 4. MAIN FUNCTION UNTUK PENGUJIAN & DEMO
// ============================================================================

void main() async {
  print('====================================================');
  print('       DEMO SISTEM KAMPUS (CAMPUS ENGINE)           ');
  print('====================================================\n');

  final engine = CampusEngine();

  // 1. Pengujian Asynchronous & Error Handling (Skenario Gagal)
  print('--- [1] SIMULASI ERROR HANDLING (KONEKSI GAGAL) ---');
  await engine.inisialisasiData(simulasiGagal: true);
  print('');

  // 2. Pengujian Asynchronous (Skenario Berhasil)
  print('--- [2] INISIALISASI DATA KAMPUS (SUCCESS) ---');
  await engine.inisialisasiData(simulasiGagal: false);
  print('');

  // 3. Menampilkan Daftar KRS
  print('--- [3] DAFTAR KRS DILAPORKAN ---');
  for (var mk in engine.krs) {
    print('- $mk');
  }
  print('');

  // 4. Deteksi Jadwal Bentrok
  print('--- [4] DETEKSI JADWAL BENTROK ---');
  final bentrok = engine.cekJadwalBentrok();
  if (bentrok.isEmpty) {
    print('Tidak ada jadwal yang bentrok.');
  } else {
    for (var pesan in bentrok) {
      print(pesan);
    }
  }
  print('');

  // 5. Perhitungan IPK (Sound Null Safety + fold)
  print('--- [5] PERHITUNGAN IPK ---');
  final ipk = engine.hitungIpk();
  print('IPK Mahasiswa saat ini: ${ipk.toStringAsFixed(2)}');
  print('');

  // 6. Menampilkan Tugas Belum Selesai Terurut berdasarkan Prioritas
  print('--- [6] TUGAS BELUM SELESAI (TERURUT PRIORITAS 1 -> 3) ---');
  var daftarTugas = engine.tugasBelumSelesaiTerurut();
  for (var t in daftarTugas) {
    print('- $t');
  }
  print('');

  // 7. Update Status Tugas Menggunakan copyWith
  print('--- [7] TANDAI TUGAS "TUGAS-02" SEBAGAI SELESAI ---');
  engine.tandaiTugasSelesai('TUGAS-02');
  print('');

  // 8. Tampilkan Kembali Tugas Belum Selesai Setelah Update
  print('--- [8] DAFTAR TUGAS BELUM SELESAI SETELAH UPDATE ---');
  daftarTugas = engine.tugasBelumSelesaiTerurut();
  for (var t in daftarTugas) {
    print('- $t');
  }
  print('');

  print('====================================================');
  print('       PENGUJIAN CAMPUS ENGINE SELESAI             ');
  print('====================================================');
}