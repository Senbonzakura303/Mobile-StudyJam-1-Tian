class Profil {
  final String nama;
  final String programStudi;
  final int semester;
  final List<String> minat;

  const Profil({
    required this.nama,
    required this.programStudi,
    required this.semester,
    required this.minat,
  });

  String sapa() => 'Halo, ${nama.split(' ').first}!';
}

void main() {
  const profil1 = Profil(
    nama: 'Septian Ramadhana',
    programStudi: 'IT',
    semester: 2,
    minat: ['Mobile', 'Web'],
  );

  const profil2 = Profil(
    nama: 'Nara Putri',
    programStudi: 'TRM',
    semester: 3,
    minat: ['UI', 'Mobile'],
  );

  final daftarProfil = [profil1, profil2];

  for (final profil in daftarProfil) {
    print(profil.sapa());
    print('Nama      : ${profil.nama}');
    print('Prodi/Sem : ${profil.programStudi} / Semester ${profil.semester}');
    print('Minat     : ${profil.minat.join(', ')}');
    print('---');
  }
}
