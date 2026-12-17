import 'package:flutter/material.dart';

void main() => runApp(const CctvApp());

const navy = Color(0xFF0A2E5C);
const blue = Color(0xFF0B6FD6);
const lightBlue = Color(0xFFE3F0FC);
const alamat = 'RT 05 RW 03 Kampung Sewan, Neglasari, Tangerang';

class Kamera {
  const Kamera(this.nama, this.lokasi);
  final String nama;
  final String lokasi;
}

const kameraUtama = Kamera('Kamera Utama', 'Jl. Mustang - Masjid');
const daftarKamera = [
  Kamera('Gerbang Utama', 'Jl. Mustang - Depan Masjid'),
  Kamera('Pos Ronda RW 03', 'RT 05 RW 03'),
  Kamera('Jalan Bendungan', 'Arah gang bendungan'),
];

class Layanan {
  const Layanan(this.nama, this.keterangan, this.ikon, this.warna, this.isi);
  final String nama;
  final String keterangan;
  final IconData ikon;
  final Color warna;
  final String isi;
}

const daftarLayanan = [
  Layanan(
    'Lapor Darurat',
    'Keadaan mendesak',
    Icons.campaign,
    Color(0xFFE53935),
    'Untuk keadaan mendesak di lingkungan RW 03. '
        'Nomor darurat pengurus RW diisi oleh admin RW sebelum aplikasi '
        'dibagikan ke warga, supaya tidak ada nomor yang salah.',
  ),
  Layanan(
    'Hubungi Pos Ronda',
    'Piket malam & siang',
    Icons.phone,
    Color(0xFF1565C0),
    'Menghubungi petugas piket Pos Ronda RW 03. '
        'Nomor pos ronda diisi oleh admin RW sebelum aplikasi '
        'dibagikan ke warga.',
  ),
  Layanan(
    'Pengumuman RW',
    'Info terbaru warga',
    Icons.campaign_outlined,
    Color(0xFF1E88E5),
    'Pengumuman resmi pengurus RW 03 untuk semua warga, '
        'seperti jadwal kerja bakti, ronda, dan kegiatan kampung.',
  ),
  Layanan(
    'Lapor Lampu Jalan Mati',
    'Bantu terang lingkungan',
    Icons.lightbulb,
    Color(0xFFF9A825),
    'Warga bisa melaporkan lampu jalan yang mati di lingkungan RW 03 '
        'supaya cepat diperbaiki dan jalan tetap terang.',
  ),
  Layanan(
    'Jadwal Ronda',
    'Lihat piket malam ini',
    Icons.calendar_month,
    Color(0xFF0D47A1),
    'Jadwal piket ronda malam warga RW 03. '
        'Nama petugas tiap malam diisi oleh pengurus RW.',
  ),
  Layanan(
    'Notifikasi Gerakan',
    'Peringatan kamera',
    Icons.notifications_active,
    Color(0xFF7B1FA2),
    'Peringatan bila kamera mendeteksi gerakan mencurigakan. '
        'Fitur ini aktif setelah kamera sungguhan terhubung.',
  ),
];

class CctvApp extends StatelessWidget {
  const CctvApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CCTV Warga RW 03',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: navy,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: const Color(0xFFF4F8FC),
      useMaterial3: true,
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;

  void _bukaKamera(Kamera kamera) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => KameraPage(kamera: kamera)));
  }

  void _bukaLayanan(Layanan layanan) {
    if (layanan.nama == 'Pengumuman RW') {
      setState(() => _tab = 2);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => LayananPage(layanan: layanan)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _Beranda(
        onKamera: _bukaKamera,
        onLayanan: _bukaLayanan,
        onPengumuman: () => setState(() => _tab = 2),
      ),
      _LiveCctv(onKamera: _bukaKamera),
      const _Pengumuman(),
      const _InfoRw(),
    ];
    return Scaffold(
      body: SafeArea(child: pages[_tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(
            icon: Icon(Icons.videocam_outlined),
            label: 'Live CCTV',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            label: 'Pengumuman',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            label: 'Info RW',
          ),
        ],
      ),
    );
  }
}

class _Beranda extends StatelessWidget {
  const _Beranda({
    required this.onKamera,
    required this.onLayanan,
    required this.onPengumuman,
  });

  final void Function(Kamera) onKamera;
  final void Function(Layanan) onLayanan;
  final VoidCallback onPengumuman;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [navy, blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white70, width: 2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.videocam,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CCTV Warga RW 03',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.white, size: 15),
                        SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            alamat,
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Pengumuman RW',
                onPressed: onPengumuman,
                style: IconButton.styleFrom(backgroundColor: Colors.white24),
                icon: const Icon(Icons.notifications, color: Colors.white),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: lightBlue,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFB9D9F7)),
                ),
                child: const ListTile(
                  leading: CircleAvatar(
                    backgroundColor: navy,
                    child: Icon(Icons.shield, color: Colors.white),
                  ),
                  title: Text(
                    'Terbuka untuk semua warga,',
                    style: TextStyle(fontWeight: FontWeight.bold, color: navy),
                  ),
                  subtitle: Text('tanpa daftar akun'),
                ),
              ),
              const SizedBox(height: 14),
              _KartuKameraUtama(onTap: () => onKamera(kameraUtama)),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Layanan untuk Warga',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      'Semua fitur gratis',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: blue, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: daftarLayanan.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisExtent:
                      172 *
                      MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.4),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, i) {
                  final layanan = daftarLayanan[i];
                  return Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => onLayanan(layanan),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 21,
                              backgroundColor: layanan.warna,
                              child: Icon(
                                layanan.ikon,
                                color: Colors.white,
                                size: 23,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: SizedBox(
                                  width: 100,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        layanan.nama,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        layanan.keterangan,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Daftar Kamera',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      'Belum terhubung',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final kamera in daftarKamera) ...[
                _KartuKamera(kamera: kamera, onTap: () => onKamera(kamera)),
                const SizedBox(height: 10),
              ],
              const Text(
                'Ini aplikasi contoh untuk ditunjukkan ke Pak RW. '
                'Gambar kamera sungguhan tampil setelah kamera RW 03 '
                'terhubung ke internet.',
                style: TextStyle(color: Colors.black54, fontSize: 12.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _KartuKameraUtama extends StatelessWidget {
  const _KartuKameraUtama({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        height: 190,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF123E6E), Color(0xFF1B6FB8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9A825),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'CONTOH',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.visibility, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Jl. Mustang - Masjid',
                            style: TextStyle(color: Colors.white, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Expanded(
              child: Center(
                child: CircleAvatar(
                  radius: 34,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.videocam, color: Colors.white, size: 38),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.schedule, color: Colors.white, size: 14),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      'Kamera Utama • Kamera belum terhubung',
                      style: TextStyle(color: Colors.white, fontSize: 11.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KartuKamera extends StatelessWidget {
  const _KartuKamera({required this.kamera, required this.onTap});

  final Kamera kamera;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [navy, blue]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.videocam, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kamera.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    kamera.lokasi,
                    style: const TextStyle(color: blue, fontSize: 12.5),
                  ),
                  const SizedBox(height: 2),
                  const Row(
                    children: [
                      Icon(Icons.circle, color: Colors.grey, size: 9),
                      SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'Belum terhubung',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: onTap,
              icon: const Icon(Icons.play_arrow, size: 18),
              label: const Text('Tonton'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveCctv extends StatelessWidget {
  const _LiveCctv({required this.onKamera});

  final void Function(Kamera) onKamera;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Live CCTV',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(alamat),
        const SizedBox(height: 14),
        const Card(
          color: lightBlue,
          elevation: 0,
          child: ListTile(
            leading: Icon(Icons.info, color: navy),
            title: Text('Kamera belum terhubung'),
            subtitle: Text(
              'Titik kamera di bawah ini masih contoh. Gambar langsung '
              'tampil setelah alamat kamera RW 03 diisi admin.',
            ),
          ),
        ),
        const SizedBox(height: 14),
        _KartuKamera(kamera: kameraUtama, onTap: () => onKamera(kameraUtama)),
        const SizedBox(height: 10),
        for (final kamera in daftarKamera) ...[
          _KartuKamera(kamera: kamera, onTap: () => onKamera(kamera)),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _Pengumuman extends StatelessWidget {
  const _Pengumuman();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: lightBlue,
            child: Icon(Icons.campaign, color: navy, size: 38),
          ),
          SizedBox(height: 16),
          Text(
            'Pengumuman RW',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Belum ada pengumuman.\n'
            'Pengumuman resmi pengurus RW 03 akan tampil di sini '
            'untuk semua warga.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _InfoRw extends StatelessWidget {
  const _InfoRw();

  @override
  Widget build(BuildContext context) {
    const kebutuhan = [
      'Ada berapa titik CCTV dan di mana saja lokasinya?',
      'Merek dan jenis kameranya apa?',
      'Ada alat perekam NVR/DVR atau tidak?',
      'Kamera sudah terhubung internet atau belum?',
      'Siapa saja yang boleh menonton: semua warga, atau pengurus saja?',
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Info RW 03',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(alamat),
        const SizedBox(height: 14),
        const Card(
          child: ListTile(
            leading: Icon(Icons.shield, color: navy),
            title: Text('Terbuka untuk semua warga'),
            subtitle: Text(
              'Warga bisa memantau titik jalan umum tanpa daftar akun. '
              'Rekaman lama dan pengaturan kamera khusus pengurus RW.',
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Yang perlu ditanyakan ke Pak RW',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < kebutuhan.length; i++)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: navy,
                child: Text(
                  '${i + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(kebutuhan[i]),
            ),
          ),
        const SizedBox(height: 14),
        const Text(
          'Foto alat perekam dan satu kamera akan sangat membantu '
          'menentukan cara menyambungkannya.',
          style: TextStyle(color: Colors.black54),
        ),
      ],
    );
  }
}

class KameraPage extends StatelessWidget {
  const KameraPage({super.key, required this.kamera});

  final Kamera kamera;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(kamera.nama),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [navy, blue]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.videocam_off, color: Colors.white, size: 56),
                  SizedBox(height: 10),
                  Text(
                    'Kamera belum terhubung',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            kamera.nama,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(kamera.lokasi, style: const TextStyle(color: blue)),
          const SizedBox(height: 12),
          const Text(
            'Ini tampilan contoh untuk Pak RW. Setelah kamera sungguhan '
            'di titik ini terhubung ke internet dan alamatnya diisi admin, '
            'gambar langsung dari kamera akan tampil di sini dan bisa '
            'ditonton semua warga tanpa daftar akun.',
          ),
        ],
      ),
    );
  }
}

class LayananPage extends StatelessWidget {
  const LayananPage({super.key, required this.layanan});

  final Layanan layanan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(layanan.nama),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: layanan.warna,
              child: Icon(layanan.ikon, color: Colors.white, size: 44),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            layanan.nama,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            layanan.keterangan,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 16),
          Text(layanan.isi),
          const SizedBox(height: 16),
          const Card(
            color: lightBlue,
            elevation: 0,
            child: ListTile(
              leading: Icon(Icons.info, color: navy),
              title: Text('Aplikasi contoh'),
              subtitle: Text(
                'Fitur ini dilengkapi setelah Pak RW menyetujui dan '
                'data pengurus RW diisi admin.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
