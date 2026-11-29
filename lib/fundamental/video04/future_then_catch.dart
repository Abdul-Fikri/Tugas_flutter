Future<String> fetchDataServer({bool isError = false}) {
  return Future.delayed(const Duration(seconds: 2), () {
    if (isError) {
      throw Exception('Koneksi ke server terputus!');
    }
    return 'Data Berhasil Diambil dari Server!';
  });
}

void main() {
  print('FUTURE (.THEN & .CATCHERROR)\n');

  print('Meminta data dari server...');

  fetchDataServer(isError: false)
      .then((value) {
        print('✅ Callback Then: $value');
      })
      .catchError((error) {
        print('❌ Callback CatchError: $error');
      })
      .whenComplete(() {
        print('🔚 Selesai (Proses Future Berakhir).\n');
      });

  print('Langkah ini langsung dieksekusi sambil menunggu server merespon...');
}