int hitungNilai1(int mapel1, int mapel2, [int? mapel3]) {
  if (mapel3 != null) {
    return mapel1 + mapel2 + mapel3;
  }
  return mapel1 + mapel2;
}

double hitungNilai2({required double mapel1, required double mapel2}) {
  return mapel1 / mapel2;
}

void hitungNilai3(int mapel1, int mapel2) {
  int nilaiAkhir = mapel1 + mapel2;
  print('Void Function dipanggil, Hasil: $nilaiAkhir');
}

void main() {
  print('FUNCTION\n');

  print('Positional Function');
  int hasil1 = hitungNilai1(75, 90);
  print('Hasil Positional (2 Parameter): $hasil1');

  int hasil1Optional = hitungNilai1(75, 90, 50);
  print('Hasil Positional dengan Optional Parameter [mapel3]: $hasil1Optional');
  print('');

  print('Named Function');

  double hasil2 = hitungNilai2(mapel2: 2, mapel1: 50);
  print('Hasil Named Function: $hasil2');
  print('');

  print('Void Function');
  hitungNilai3(80, 85);
}