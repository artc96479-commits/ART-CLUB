import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:art_club/main.dart';

class _PreviewAssetBundle extends CachingAssetBundle {
  static final Uint8List _pixel = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/Z9sAAAAASUVORK5CYII=',
  );

  @override
  Future<ByteData> load(String key) async => ByteData.sublistView(_pixel);
}

void main() {
  testWidgets('ART CLUB launches and switches main navigation tabs', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: _PreviewAssetBundle(),
        child: const ArtClub(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('ART CLUB'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);

    await tester.tap(find.text('الرسائل').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('محادثاتك وتنبيهات التواصل'), findsOneWidget);

    await tester.tap(find.text('حسابي').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('الملف الشخصي'), findsOneWidget);
  });
}
