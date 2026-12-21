import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golly/data/providers/database_provider.dart';
import 'package:golly/setup/device_capabilities.dart';
import 'package:golly/setup/model_installer.dart';
import 'package:golly/setup/setup_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'setup_view_model_test.dart' show FakeInstaller;

/// Lists a partial file that is deleted before it can be measured.
class VanishingDir extends Fake implements Directory {
  @override
  Stream<FileSystemEntity> list({bool recursive = false, bool followLinks = true}) =>
      Stream.value(File('/gone/com.bbflight.background_downloader-1'));
}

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

  test('measures the largest leftover: after a forced stop the older ones are never reused', () async {
    final dir = Directory.systemTemp.createTempSync('model');
    addTearDown(() => dir.deleteSync(recursive: true));
    void write(String name, int mb) => File('${dir.path}/$name').writeAsBytesSync(List.filled(mb * 1024 * 1024, 0));
    final modelPath = '${dir.path}/m.litertlm';
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 0);
    write('com.bbflight.background_downloader-123', 2);
    write('app.sqlite', 1);
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 2);
    write('com.bbflight.background_downloader456', 1);
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 2);
    write('m.litertlm', 3);
    expect(await readDownloadedMb(modelPath: modelPath, partialDir: dir), 3);
  });

  // At launch flutter_edge_ai deletes old partial files, and a finished one is moved.
  test('a partial file that disappears while measuring counts as nothing', () async {
    expect(await readDownloadedMb(modelPath: '/gone/m.litertlm', partialDir: VanishingDir()), 0);
  });

  // Refreshed without a listener, as the view model does: the provider is disposed at its first await.
  test('on Android the capabilities include the partial download', () async {
    final dir = Directory.systemTemp.createTempSync('support');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/com.bbflight.background_downloader-1').writeAsBytesSync(List.filled(2 * 1024 * 1024, 0));
    final container = ProviderContainer.test(overrides: [
      modelInstallerProvider.overrideWithValue(FakeInstaller()),
      appSupportDirProvider.overrideWithValue(dir),
    ]);
    final caps = await container.refresh(deviceCapabilitiesProvider.future);
    expect(caps.downloadedMb, 2);
  });
}
