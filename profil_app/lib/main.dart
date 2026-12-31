import 'package:material_ui/material_ui.dart';
import 'profil.dart';

const biru = Color(0xFF1557C0);
const biruMuda = Color(0xFFE8F0FE);
const tinta = Color(0xFF0E2245);

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Profil Saya',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Profil Peserta'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: biru,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(inisial),
                  const SizedBox(height: 60),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profilUtama.nama,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: tinta,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _info(),
                        const SizedBox(height: 32),
                        const Text(
                          'Minat',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: tinta,
                          ),
                        ),
                        const SizedBox(height: 4),
                        for (final item in profilUtama.minat) _barisMinat(item),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Blok biru berisi sapaan, avatar menumpang di tepi bawahnya
  Widget _header(String inisial) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 160,
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          alignment: Alignment.topLeft,
          decoration: const BoxDecoration(
            color: biru,
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(56)),
          ),
          child: Text(
            profilUtama.sapa(),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          left: 24,
          bottom: -44,
          child: CircleAvatar(
            radius: 48,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 42,
              backgroundColor: biruMuda,
              child: Text(
                inisial,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: biru,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Program studi dan semester dalam dua kolom
  Widget _info() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: biruMuda,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: _kolom('Program studi', profilUtama.programStudi),
          ),
          Expanded(child: _kolom('Semester', '${profilUtama.semester}')),
        ],
      ),
    );
  }

  Widget _kolom(String label, String nilai) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black54)),
        const SizedBox(height: 4),
        Text(
          nilai,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: tinta,
          ),
        ),
      ],
    );
  }

  Widget _barisMinat(String item) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: biruMuda, width: 2)),
      ),
      child: Text(
        item,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: tinta,
        ),
      ),
    );
  }
}
