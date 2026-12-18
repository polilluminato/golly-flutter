import 'package:flutter_local_ai/setup/device_capabilities.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parseMemTotalMb reads MemTotal in kB', () {
    expect(parseMemTotalMb('MemTotal:       16012345 kB\nMemFree:  100 kB\n'), 15637);
  });

  test('parseDfAvailMb reads the avail column in bytes', () {
    expect(parseDfAvailMb('    Avail\n8589934592\n'), 8192);
  });

  test('parseDfAvailMb returns null on unexpected output', () {
    expect(parseDfAvailMb('garbage'), isNull);
  });
}
