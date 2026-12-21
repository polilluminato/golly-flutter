import 'package:flutter_test/flutter_test.dart';
import 'package:golly/setup/format_gb.dart';

void main() {
  test('RAM and disk in GB', () => expect(formatGb(7800), '7,6'));

  test('file size in decimal GB', () {
    expect(formatFileSizeGb(2481831936), '2,5');
    expect(formatFileSizeGb(3486040064), '3,5');
  });
}
