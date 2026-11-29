void main() {
  print('LOOPING\n');

  print('Standard For Loop');
  for (int i = 1; i <= 3; i++) {
    print('Iterasi ke-$i');
  }
  print('');

  print('For-in Loop');
  List<String> daftarMatkul = ['Pemrograman Dart', 'Flutter UI', 'Basis Data'];
  for (var matkul in daftarMatkul) {
    print('Mata Kuliah: $matkul');
  }
  print('');

  print('While Loop');
  int angkaWhile = 1;
  while (angkaWhile <= 3) {
    print('Angka While: $angkaWhile');
    angkaWhile++;
  }
  print('');

  print('Do-While Loop');
  int angkaDo = 1;
  do {
    print('Angka Do-While: $angkaDo');
    angkaDo++;
  } while (angkaDo <= 3);
}