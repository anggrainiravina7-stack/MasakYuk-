import 'package:flutter_test/flutter_test.dart';
import 'package:masak_yuk/main.dart';

void main() {
  testWidgets('MasakYukApp smoke test - verifies initial navigation and title',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MasakYukApp());
    await tester.pumpAndSettle();

    // Verify that the app header title appears
    expect(find.text('Masak Apa Hari Ini?'), findsOneWidget);

    // Verify navigation tabs
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Cari Resep'), findsOneWidget);
    expect(find.text('Kulkas Kos'), findsOneWidget);
    expect(find.text('Favorit'), findsOneWidget);
  });
}
