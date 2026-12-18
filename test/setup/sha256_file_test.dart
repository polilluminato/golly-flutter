import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_local_ai/setup/sha256_file.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('sha'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('hashes a small file', () async {
    final file = File('${dir.path}/abc')..writeAsStringSync('abc');
    expect(await sha256OfFile(file.path), 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad');
  });

  test('hashes a multi-chunk file and reports progress up to 1', () async {
    final bytes = List<int>.filled(5 * 1024 * 1024, 0);
    final file = File('${dir.path}/zeros')..writeAsBytesSync(bytes);
    final fractions = <double>[];
    final hash = await sha256OfFile(file.path, onProgress: fractions.add);
    expect(hash, sha256.convert(bytes).toString());
    expect(fractions.last, 1.0);
  });
}
