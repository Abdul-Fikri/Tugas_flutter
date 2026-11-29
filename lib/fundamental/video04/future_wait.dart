Future<String> fetchUser() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'User: Fikri';
}

Future<String> fetchKrs() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'KRS: 4 Mata Kuliah';
}

Future<String> fetchTugas() async {
  await Future.delayed(const Duration(milliseconds: 1500));
  return 'Tugas: 2 Tugas Pending';
}

void main() async {
  print('FUTURE.WAIT() (PARALLEL FETCH)\n');

  final Stopwatch stopwatch = Stopwatch()..start();
  print('🔄 Memulai pengambilan 3 data dari server secara paralel...');

  try {
    List<String> hasilParalel = await Future.wait([
      fetchUser(),
      fetchKrs(),
      fetchTugas(),
    ]);

    print('\n✅ Semua data berhasil dimuat secara bersamaan:');
    print('1. ${hasilParalel[0]}');
    print('2. ${hasilParalel[1]}');
    print('3. ${hasilParalel[2]}');
  } catch (e) {
    print('❌ Gagal memuat salah satu data: $e');
  }

  stopwatch.stop();
  print('\n⏱️ Total waktu eksekusi: ${stopwatch.elapsed.inSeconds} detik');
}