import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:art_club/main.dart';

void main() {
  test('ART CLUB entry point and visual theme are configured', () {
    expect(const ArtClub(), isA<ArtClub>());
    expect(bg, const Color(0xFF08070D));
    expect(panel, const Color(0xFF171321));
    expect(violet, const Color(0xFF8053C9));
    expect(gold, const Color(0xFFE1BD72));
  });
}
