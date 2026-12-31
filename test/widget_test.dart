import 'package:flutter_test/flutter_test.dart';
import 'package:art_club/main.dart';

void main() {
  testWidgets('ART CLUB opens and main navigation switches screens', (tester) async {
    await tester.pumpWidget(const ArtClub());
    await tester.pumpAndSettle();

    expect(find.text('الغرف المميزة'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);

    await tester.tap(find.text('الرسائل'));
    await tester.pumpAndSettle();
    expect(find.text('محادثاتك وتنبيهات التواصل'), findsOneWidget);

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    expect(find.text('الملف الشخصي'), findsOneWidget);
  });
}
