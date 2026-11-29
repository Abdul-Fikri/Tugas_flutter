class Mahasiswa {
  String nama;
  String nim;

  Mahasiswa({
    required this.nama,
    required this.nim,
  });

  void perkenalkanDiri() {
    print('Halo, nama saya $nama dengan NIM $nim.');
  }
}

class MahasiswaAktif extends Mahasiswa {
  int semester;

  MahasiswaAktif({
    required String nama,
    required String nim,
    required this.semester,
  }) : super(nama: nama, nim: nim);

  @override
  void perkenalkanDiri() {
    print('Halo, nama saya $nama (NIM: $nim), saat ini semester $semester.');
  }
}

void main() {
  print('OOP CLASS, OBJECT, & INHERITANCE\n');

  Mahasiswa mhs1 = Mahasiswa(nama: 'Fikri', nim: '2024001');
  mhs1.perkenalkanDiri();

  print('');

  MahasiswaAktif mhs2 = MahasiswaAktif(
    nama: 'Asep',
    nim: '2024002',
    semester: 4,
  );
  mhs2.perkenalkanDiri();
}