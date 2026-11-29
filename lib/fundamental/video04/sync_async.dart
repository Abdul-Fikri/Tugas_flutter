void main() {
  print('SYNCHRONOUS & ASYNCHRONOUS\n');

  print('1. Mengambil data mahasiswa...');
  print('2. Data mahasiswa berhasil diproses.');
  print('');

  print('Asynchronous dengan Future.delayed');
  print('A. Memulai download file...');

  Future.delayed(const Duration(seconds: 2), () {
    print('C. [ASYNC] Download file selesai (setelah jeda 2 detik).');
  });

  print('B. Program tetap berjalan ke baris ini tanpa menunggu download selesai.');
}