void main() {
  print('TIPE DATA\n');

  var mahasiswa = 'Jejen';
  print('mahasiswa : $mahasiswa');

  String nama = 'Aan';
  print('nama   : $nama');

  int semester = 4;
  print('semester  : $semester');

  double ipk = 3.8;
  print('IPK    : $ipk');

  bool isLulus = true;
  print('Status Lulus  : $isLulus');

  List<String> jurusan = ['Teknik Informatika', 'Sistem Informasi', 'DKV'];
  print('List jurusan  : $jurusan');
  print('Elemen ke-0   : ${jurusan[0]}');

  Map<String, dynamic> dataMahasiswa = {
    'nama': 'BBM',
    'kelas': 'T2',
    'semester': 4,
  };
  print('Map data      : $dataMahasiswa');
  print('Value key nama: ${dataMahasiswa['nama']}');
}