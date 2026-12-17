import 'package:flutter/material.dart';

void main() => runApp(const CctvApp());

const navy = Color(0xFF0B2A4A);
const cameras = [
  'Jl. Mustang - Masjid',
  'Gerbang Utama',
  'Pos Ronda RW 03',
  'Jalan Bendungan'
];
const services = [
  'Lapor Darurat',
  'Hubungi Pos Ronda',
  'Pengumuman RW',
  'Lapor Lampu Jalan Mati',
  'Jadwal Ronda',
  'Notifikasi Gerakan',
];

class CctvApp extends StatelessWidget {
  const CctvApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CCTV Warga RW 03',
        theme: ThemeData(colorSchemeSeed: navy, useMaterial3: true),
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
  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('CCTV Warga RW 03',
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: navy)),
          const Text('RT 05 RW 03 Kampung Sewan, Neglasari, Tangerang'),
          const SizedBox(height: 16),
          Card(
            color: navy,
            child: const Padding(
              padding: EdgeInsets.all(24),
              child: Column(children: [
                Icon(Icons.videocam, color: Colors.white, size: 48),
                SizedBox(height: 8),
                Text('Kamera Utama: Jl. Mustang - Masjid',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                Text('Kamera belum terhubung',
                    style: TextStyle(color: Colors.white70)),
              ]),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Layanan Warga',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          for (final s in services)
            Card(
              child: ListTile(
                leading: const Icon(Icons.campaign, color: navy),
                title: Text(s),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('$s: nomor/formulir diisi admin RW.')),
                ),
              ),
            ),
          const SizedBox(height: 16),
          const Text('Daftar Kamera',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          for (final c in cameras)
            Card(
              child: ListTile(
                leading: const Icon(Icons.videocam, color: navy),
                title: Text(c),
                subtitle: const Text('Kamera belum terhubung'),
                trailing: FilledButton(
                  onPressed: () =>
                      ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Kamera belum terhubung. Alamat stream diisi admin.')),
                  ),
                  child: const Text('Tonton'),
                ),
              ),
            ),
        ],
      ),
      const Center(child: Text('Live CCTV: kamera belum terhubung')),
      const Center(child: Text('Pengumuman RW')),
      const Center(
          child: Text(
              'Info RW 03\nRT 05 RW 03 Kampung Sewan, Neglasari, Tangerang')),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('CCTV Warga RW 03'),
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(
              icon: Icon(Icons.videocam), label: 'Live CCTV'),
          NavigationDestination(
              icon: Icon(Icons.campaign), label: 'Pengumuman'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Info RW'),
        ],
      ),
    );
  }
}
