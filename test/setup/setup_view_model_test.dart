import 'dart:io';
import 'dart:async';

import 'package:flutter_local_ai/setup/compatibility.dart';
import 'package:flutter_local_ai/setup/device_capabilities.dart';
import 'package:flutter_local_ai/setup/model_installer.dart';
import 'package:flutter_local_ai/setup/setup_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Env.modelSha256 is '' in tests (no dart-define), so '' is the "correct" hash.
const correctHash = '';

class FakeInstaller implements ModelInstaller {
  FakeInstaller({this.isAlreadyInstalled = false, this.installError});
  bool isAlreadyInstalled;
  Object? installError;
  int installCalls = 0;
  int activateCalls = 0;
  final List<String> uninstalled = [];

  @override
  Future<bool> isInstalled(String fileName) async => isAlreadyInstalled;
  @override
  Future<String> modelPath(String fileName) async => '/models/$fileName';
  @override
  Future<void> install({required String url, required void Function(int percent) onProgress}) async {
    installCalls++;
    final error = installError;
    if (error != null) throw error;
    onProgress(100);
    isAlreadyInstalled = true;
  }

  @override
  Future<void> activate(String url) async => activateCalls++;
  @override
  Future<void> uninstall(String fileName) async {
    uninstalled.add(fileName);
    isAlreadyInstalled = false;
  }
}

void main() {
  late FakeInstaller installer;
  late String hashResult;
  late int hashCalls;
  Object? hashError;

  ProviderContainer makeContainer({int ramMb = 16000, Object? capsError}) => ProviderContainer.test(
    overrides: [
      modelInstallerProvider.overrideWithValue(installer),
      deviceCapabilitiesProvider.overrideWith((ref) async {
        if (capsError != null) throw capsError;
        return DeviceCapabilities(totalRamMb: ramMb, freeDiskMb: 50000);
      }),
      sha256OfFileProvider.overrideWithValue((path, {onProgress}) async {
        hashCalls++;
        final error = hashError;
        if (error != null) throw error;
        onProgress?.call(1);
        return hashResult;
      }),
    ],
  );

  Future<SetupState> settle(ProviderContainer container) {
    final done = Completer<SetupState>();
    container.listen<SetupState>(setupViewModelProvider, (_, next) {
      final isFinal = next is SetupReady || next is SetupFailed || next is SetupIncompatible;
      if (isFinal && !done.isCompleted) done.complete(next);
    }, fireImmediately: true);
    return done.future;
  }

  setUp(() {
    installer = FakeInstaller();
    hashResult = correctHash;
    hashCalls = 0;
    hashError = null;
    SharedPreferences.setMockInitialValues({});
  });

  test('installed and verified model goes straight to ready', () async {
    installer.isAlreadyInstalled = true;
    SharedPreferences.setMockInitialValues({verifiedShaKey: correctHash});
    expect(await settle(makeContainer()), const SetupState.ready());
    expect(installer.installCalls, 0);
    expect(installer.activateCalls, 1);
    expect(hashCalls, 0);
  });

  test('installed but never verified is re-hashed', () async {
    installer.isAlreadyInstalled = true;
    expect(await settle(makeContainer()), const SetupState.ready());
    expect(hashCalls, 1);
    expect(installer.installCalls, 0);
  });

  test('fresh install downloads, verifies and stores the hash', () async {
    expect(await settle(makeContainer()), const SetupState.ready());
    expect(installer.installCalls, 1);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(verifiedShaKey), correctHash);
  });

  test('hash mismatch uninstalls and fails', () async {
    hashResult = 'bad';
    expect(await settle(makeContainer()), const SetupState.failed(SetupFailure.hashMismatch));
    expect(installer.uninstalled, isNotEmpty);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(verifiedShaKey), isNull);
  });

  test('download error fails without marking verified', () async {
    installer.installError = Exception('network');
    expect(await settle(makeContainer()), const SetupState.failed(SetupFailure.download));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(verifiedShaKey), isNull);
  });

  test('retry after failure restarts download', () async {
    installer.installError = Exception('network');
    final container = makeContainer();
    await settle(container);
    installer.installError = null;
    await container.read(setupViewModelProvider.notifier).retry();
    expect(container.read(setupViewModelProvider), const SetupState.ready());
    expect(installer.installCalls, 2);
  });

  test('low RAM is incompatible and downloads nothing', () async {
    final state = await settle(makeContainer(ramMb: 4000));
    expect(state, isA<SetupIncompatible>());
    expect((state as SetupIncompatible).issues.single, isA<RamIssue>());
    expect(installer.installCalls, 0);
  });

  test('a capability read error fails with retry instead of hanging', () async {
    final state = await settle(makeContainer(capsError: const FormatException('MemTotal')));
    expect(state, const SetupState.failed(SetupFailure.unexpected));
  });

  test('an unreadable model file during verification fails instead of hanging', () async {
    installer.isAlreadyInstalled = true;
    hashError = const FileSystemException('gone');
    expect(await settle(makeContainer()), const SetupState.failed(SetupFailure.unexpected));
  });
}
