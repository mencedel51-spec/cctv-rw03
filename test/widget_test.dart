import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cctv_rw03/main.dart';

void main() {
  Future<void> ukuranHp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('beranda tampil lengkap dan jujur', (tester) async {
    await ukuranHp(tester);
    await tester.pumpWidget(const CctvApp());
    expect(find.text('CCTV Warga RW 03'), findsOneWidget);
    expect(find.text(alamat), findsOneWidget);
    expect(find.text('Terbuka untuk semua warga,'), findsOneWidget);
    expect(find.text('CONTOH'), findsOneWidget);
    expect(find.text('LIVE'), findsNothing);
    expect(find.text('Layanan untuk Warga'), findsOneWidget);
    for (final layanan in daftarLayanan) {
      expect(find.text(layanan.nama), findsWidgets);
    }
  });

  testWidgets('ketuk layanan membuka halaman layanan', (tester) async {
    await ukuranHp(tester);
    await tester.pumpWidget(const CctvApp());
    await tester.ensureVisible(find.text('Lapor Darurat').first);
    await tester.tap(find.text('Lapor Darurat').first);
    await tester.pumpAndSettle();
    expect(find.text('Keadaan mendesak'), findsWidgets);
    expect(find.textContaining('Nomor darurat pengurus RW'), findsOneWidget);
  });

  testWidgets('ketuk Tonton membuka halaman kamera belum terhubung', (
    tester,
  ) async {
    await ukuranHp(tester);
    await tester.pumpWidget(const CctvApp());
    await tester.scrollUntilVisible(
      find.text('Tonton').first,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Tonton').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tonton').first);
    await tester.pumpAndSettle();
    expect(find.text('Kamera belum terhubung'), findsOneWidget);
    expect(find.textContaining('tampilan contoh untuk Pak RW'), findsOneWidget);
  });

  testWidgets('semua tab bawah bisa dibuka', (tester) async {
    await ukuranHp(tester);
    await tester.pumpWidget(const CctvApp());
    await tester.tap(find.text('Live CCTV'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Titik kamera di bawah ini masih contoh'),
      findsOneWidget,
    );

    await tester.tap(find.text('Pengumuman'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Belum ada pengumuman'), findsOneWidget);

    await tester.tap(find.text('Info RW'));
    await tester.pumpAndSettle();
    expect(find.text('Yang perlu ditanyakan ke Pak RW'), findsOneWidget);
    expect(find.textContaining('berapa titik CCTV'), findsOneWidget);
  });
}
