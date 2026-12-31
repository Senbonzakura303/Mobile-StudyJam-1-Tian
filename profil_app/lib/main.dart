import 'package:material_ui/material_ui.dart';
import 'profil.dart';

const biru = Color(0xFF1557C0);
const biruGradasi = Color(0xFF1E67D6);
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
                  const SizedBox(height: 56),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profilUtama.nama,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            height: 1.2,
                            color: tinta,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _info(),
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            const Text(
                              'Minat',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: tinta,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: biruMuda,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${profilUtama.minat.length}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: biru,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < profilUtama.minat.length; i++) ...[
                          _kartuMinat(profilUtama.minat[i]),
                          if (i < profilUtama.minat.length - 1)
                            const SizedBox(height: 12),
                        ],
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
          height: 144,
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          alignment: Alignment.topLeft,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [biru, biruGradasi],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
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
          bottom: -40,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: biru.withValues(alpha: 0.16),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 39,
                backgroundColor: biruMuda,
                child: Text(
                  inisial,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: biru,
                  ),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: biruMuda,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: biru.withValues(alpha: 0.12)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: _kolom('Program studi', profilUtama.programStudi),
            ),
            Container(
              width: 1,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              color: biru.withValues(alpha: 0.15),
            ),
            Expanded(
              flex: 1,
              child: _kolom('Semester', '${profilUtama.semester}'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kolom(String label, String nilai) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: tinta.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          nilai,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.25,
            color: tinta,
          ),
        ),
      ],
    );
  }

  Widget _kartuMinat(String item) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: biru.withValues(alpha: 0.32),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: biru.withValues(alpha: 0.16)),
      ),
      child: Text(
        item,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: tinta,
        ),
      ),
    );
  }
}
