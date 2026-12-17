import 'package:flutter_test/flutter_test.dart';
import 'package:cctv_rw03/main.dart';

void main() {
  testWidgets('beranda tampil', (tester) async {
    await tester.pumpWidget(const CctvApp());
    expect(find.text('CCTV Warga RW 03'), findsWidgets);
  });
}
