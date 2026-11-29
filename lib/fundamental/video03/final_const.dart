void main() {
  print('FINAL_CONST\n');

  String nama = 'Fikri';
  nama = 'Asep'; 
  print('Variabel biasa (nama): $nama');

  final String namaFinal = 'Asep';
  
  final DateTime waktuSekarang = DateTime.now(); // Diisi saat program berjalan
  print('final namaFinal: $namaFinal');
  print('final waktuSekarang (Runtime): $waktuSekarang');

  const double pi = 3.14;
  const int jamDalamSehari = 24;
  
  print('const pi: $pi');
  print('const jamDalamSehari: $jamDalamSehari');
}