import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:art_club/main.dart';

void main() {
  testWidgets('ART CLUB launches and switches main navigation tabs', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Use Flutter's real asset bundle so the generated AssetManifest is decoded
    // exactly as it is in the application and release build.
    await tester.pumpWidget(const ArtClub());
    await tester.pumpAndSettle();

    expect(find.text('ART CLUB'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);

    await tester.tap(find.text('الرسائل').last);
    await tester.pumpAndSettle();
    expect(find.text('محادثاتك وتنبيهات التواصل'), findsOneWidget);

    await tester.tap(find.text('حسابي').last);
    await tester.pumpAndSettle();
    expect(find.text('الملف الشخصي'), findsOneWidget);
  });
}
