void main() {
  print('consdition\n');

  int nilai = 80;

  print('nilai: $nilai');

  print('if - else if - else');
  if (nilai >= 80) {
    print('Kondisi Terpenuhi: Nilai A');
  } else if (nilai >= 50) {
    print('Kondisi Terpenuhi: Nilai B');
  } else {
    print('Kondisi Terpenuhi: Tidak Lulus');
  }
  print('');

  print('Ternary Operator (? :)');
  String hasil = (nilai >= 80) ? 'Lulus A' : 'Tidak A';
  print('Hasil Ternary: $hasil');
}