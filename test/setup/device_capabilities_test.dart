import 'dart:io';

import 'package:golly/setup/device_capabilities.dart';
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

  test('measures the partial and the finished download, nothing else', () async {
    final dir = Directory.systemTemp.createTempSync('model');
    addTearDown(() => dir.deleteSync(recursive: true));
    void write(String name, int mb) => File('${dir.path}/$name').writeAsBytesSync(List.filled(mb * 1024 * 1024, 0));
    final modelPath = '${dir.path}/m.litertlm';
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 0);
    write('com.bbflight.background_downloader-123', 2);
    write('app.sqlite', 1);
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 2);
    write('m.litertlm', 3);
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 5);
  });
}
