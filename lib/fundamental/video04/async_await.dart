// Fungsi async yang mengembalikan data jadwal kuliah setelah jeda 1.5 detik
Future<String> getJadwalKuliah({bool simulasiGagal = false}) async {
  await Future.delayed(const Duration(milliseconds: 1500));
  
  if (simulasiGagal) {
    throw Exception('Gagal memuat jadwal: Server Maintenance');
  }
  
  return 'Jadwal Kuliah: Pemrograman Dart - Senin Jam 08:00';
}

void main() async {
  print('ASYNC, AWAIT, & TRY-CATCH\n');

  print('Fetching Data Berhasil');
  try {
    print('Sedang mengunduh jadwal...');
    String hasil = await getJadwalKuliah(simulasiGagal: false);
    print('✅ Hasil: $hasil');
  } catch (e) {
    print('❌ Terjadi Error: $e');
  }
  print('');

  print('Error Handling');
  try {
    print('Sedang mengunduh jadwal...');
    String hasil = await getJadwalKuliah(simulasiGagal: true);
    print('✅ Hasil: $hasil');
  } catch (e) {
    print('❌ Terjadi Error di Catch Block: $e');
  } finally {
    print('🔚 Blok finally selalu dieksekusi di akhir.');
  }
}