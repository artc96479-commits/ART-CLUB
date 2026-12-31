import 'package:flutter_test/flutter_test.dart';
import 'package:art_club/main.dart';

void main() {
  testWidgets('ART CLUB rebuilt home screen renders', (tester) async {
    await tester.pumpWidget(const ArtClub());
    expect(find.text('ART CLUB'), findsWidgets);
    expect(find.text('الغرف المميزة'), findsOneWidget);
  });
}
