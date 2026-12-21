import 'package:flutter_test/flutter_test.dart';
import 'package:golly/setup/format_gb.dart';

void main() {
  test('RAM and disk in GB', () => expect(formatGb(7800), '7,6'));

  test('space to free is never rounded down', () {
    expect(formatGbUp(40), '0,1');
    expect(formatGbUp(2048), '2,0');
  });

  test('available space is never rounded up', () => expect(formatGbDown(8190), '7,9'));

  test('file size in decimal GB', () {
    expect(formatFileSizeGb(2481831936), '2,5');
    expect(formatFileSizeGb(3486040064), '3,5');
  });
}
