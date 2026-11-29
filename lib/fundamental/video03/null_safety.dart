void main() {
  print('NULL SAFETY\n');

  String namaWajib = 'Fikri';
  print('Nama Wajib: $namaWajib');

  String? namaNullable; 
  print('Nama Nullable (Awal): $namaNullable');
  
  namaNullable = 'Asep';
  print('Nama Nullable (Setelah diisi): $namaNullable');

  String? kota;
  String alamat = kota ?? 'Kota Belum Diisi'; 
  print('Alamat (dengan operator ??): $alamat');

  String? nilaiString = '100';
  int nilaiAngka = int.parse(nilaiString!); 
  print('Nilai Angka (! operator): $nilaiAngka');

  late String deskripsi;
  deskripsi = 'Belajar Flutter dari Dasar'; 
  print('Late Variables: $deskripsi');
}