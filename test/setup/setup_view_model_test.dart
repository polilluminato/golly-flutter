import 'dart:io';
import 'dart:async';

import 'package:golly/app/env.dart';
import 'package:golly/setup/device_capabilities.dart';
import 'package:golly/setup/model_installer.dart';
import 'package:golly/setup/setup_view_model.dart';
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

/// Never finishes: an Android download without a network, or whose app is closed.
class StuckInstaller extends FakeInstaller {
  final Completer<void> started = Completer<void>();
  late void Function(int percent) report;
  @override
  Future<void> install({required String url, required void Function(int percent) onProgress}) {
    report = onProgress;
    started.complete();
    return Completer<void>().future;
  }
}

void main() {
  late FakeInstaller installer;
  late String hashResult;
  late int hashCalls;
  late int ramMb;
  late int freeDiskMb;
  late int downloadedMb;
  late int capsReads;
  Object? hashError;
  Object? capsError;

  ProviderContainer makeContainer() => ProviderContainer.test(
    overrides: [
      modelInstallerProvider.overrideWithValue(installer),
      deviceCapabilitiesProvider.overrideWith((ref) async {
        capsReads++;
        final error = capsError;
        if (error != null) throw error;
        return DeviceCapabilities(totalRamMb: ramMb, freeDiskMb: freeDiskMb, downloadedMb: downloadedMb);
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

  /// Waits for the setup to stop at a state that needs the user, or at ready.
  Future<SetupState> settle(ProviderContainer container) {
    final done = Completer<SetupState>();
    container.listen<SetupState>(setupViewModelProvider, (_, next) {
      final isWaiting = switch (next) {
        SetupWelcome() || SetupDeviceChecked() || SetupFailed() || SetupInstalled() || SetupReady() => true,
        SetupStarting() || SetupCheckingDevice() || SetupDownloading() || SetupVerifying() => false,
      };
      if (isWaiting && !done.isCompleted) done.complete(next);
    }, fireImmediately: true);
    return done.future;
  }

  SetupViewModel viewModel(ProviderContainer container) => container.read(setupViewModelProvider.notifier);
  SetupState current(ProviderContainer container) => container.read(setupViewModelProvider);

  /// A device whose owner already accepted, stopped at the device check.
  Future<ProviderContainer> makeCheckedContainer() async {
    SharedPreferences.setMockInitialValues({consentKey: true});
    final container = makeContainer();
    expect(await settle(container), isA<SetupDeviceChecked>());
    return container;
  }

  setUp(() {
    installer = FakeInstaller();
    hashResult = correctHash;
    hashCalls = 0;
    hashError = null;
    capsError = null;
    ramMb = 16000;
    freeDiskMb = 50000;
    downloadedMb = 0;
    capsReads = 0;
    SharedPreferences.setMockInitialValues({});
  });

  group('launch', () {
    test('the first one asks for consent and downloads nothing', () async {
      expect(await settle(makeContainer()), const SetupState.welcome(isConsentGiven: false));
      expect(installer.installCalls, 0);
    });

    test('with consent and no model stops at the device check, without flashing the step while checking', () async {
      SharedPreferences.setMockInitialValues({consentKey: true});
      final container = makeContainer();
      final states = <SetupState>[];
      container.listen(setupViewModelProvider, (_, next) => states.add(next), fireImmediately: true);
      expect(await settle(container), isA<SetupDeviceChecked>());
      expect(states, isNot(contains(const SetupState.checkingDevice())));
      expect(installer.installCalls, 0);
    });

    test('with consent and a verified model goes straight to ready', () async {
      installer.isAlreadyInstalled = true;
      SharedPreferences.setMockInitialValues({consentKey: true, verifiedShaKey: correctHash});
      expect(await settle(makeContainer()), const SetupState.ready());
      expect(installer.installCalls, 0);
      expect(installer.activateCalls, 1);
      expect(hashCalls, 0);
    });

    test('with consent and an unverified model re-hashes it', () async {
      installer.isAlreadyInstalled = true;
      SharedPreferences.setMockInitialValues({consentKey: true});
      expect(await settle(makeContainer()), const SetupState.installed());
      expect(hashCalls, 1);
      expect(installer.installCalls, 0);
    });

    test('a download the user started and the app closing interrupted goes on', () async {
      final interrupted = StuckInstaller();
      installer = interrupted;
      final first = await makeCheckedContainer();
      unawaited(viewModel(first).startDownload());
      await interrupted.started.future;
      first.dispose();
      installer = FakeInstaller();
      expect(await settle(makeContainer()), const SetupState.installed());
      expect(installer.installCalls, 1);
    });

    test('an interrupted download does not go on without enough disk', () async {
      freeDiskMb = 1000;
      SharedPreferences.setMockInitialValues({consentKey: true, startedDownloadKey: Env.modelUrl});
      expect(await settle(makeContainer()), isA<SetupDeviceChecked>());
      expect(installer.installCalls, 0);
    });

    test('an interrupted download of another model does not start this one', () async {
      SharedPreferences.setMockInitialValues({consentKey: true, startedDownloadKey: 'https://other/model'});
      expect(await settle(makeContainer()), isA<SetupDeviceChecked>());
      expect(installer.installCalls, 0);
    });

    test('low RAM blocks even with the model installed', () async {
      installer.isAlreadyInstalled = true;
      ramMb = 4000;
      SharedPreferences.setMockInitialValues({consentKey: true, verifiedShaKey: correctHash});
      final state = await settle(makeContainer());
      expect((state as SetupDeviceChecked).report.hasEnoughRam, isFalse);
    });

    test('a capability read error fails, then retry recovers', () async {
      capsError = const FormatException('MemTotal');
      SharedPreferences.setMockInitialValues({consentKey: true});
      final container = makeContainer();
      expect(await settle(container), const SetupState.failed(SetupFailure.deviceCheck));
      capsError = null;
      await viewModel(container).retry();
      expect(current(container), isA<SetupDeviceChecked>());
    });

    test('an unreadable model file during verification fails instead of hanging', () async {
      installer.isAlreadyInstalled = true;
      hashError = const FileSystemException('gone');
      SharedPreferences.setMockInitialValues({consentKey: true});
      expect(await settle(makeContainer()), const SetupState.failed(SetupFailure.unexpected));
    });
  });

  group('consent', () {
    test('is stored and leads to the device check', () async {
      final container = makeContainer();
      await settle(container);
      await viewModel(container).acceptConsent();
      expect(current(container), isA<SetupDeviceChecked>());
      expect((await SharedPreferences.getInstance()).getBool(consentKey), isTrue);
      expect(installer.installCalls, 0);
    });

    test('with a verified model goes to ready without downloading or hashing', () async {
      installer.isAlreadyInstalled = true;
      SharedPreferences.setMockInitialValues({verifiedShaKey: correctHash});
      final container = makeContainer();
      expect(await settle(container), const SetupState.welcome(isConsentGiven: false));
      await viewModel(container).acceptConsent();
      expect(current(container), const SetupState.ready());
      expect(installer.installCalls, 0);
      expect(hashCalls, 0);
    });
  });

  group('device check', () {
    test('rechecking reads the free disk again', () async {
      freeDiskMb = 1000;
      final container = await makeCheckedContainer();
      expect((current(container) as SetupDeviceChecked).report.canRun, isFalse);
      freeDiskMb = 50000;
      await viewModel(container).recheckDevice();
      expect((current(container) as SetupDeviceChecked).report.canRun, isTrue);
    });

    test('a double tap on recheck checks once', () async {
      freeDiskMb = 1000;
      final container = await makeCheckedContainer();
      final before = capsReads;
      await Future.wait([viewModel(container).recheckDevice(), viewModel(container).recheckDevice()]);
      expect(capsReads, before + 1);
    });

    test('a device that cannot run the model never downloads', () async {
      ramMb = 4000;
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      expect(installer.installCalls, 0);
    });

    test('back returns to the welcome step with the consent ticked', () async {
      final container = await makeCheckedContainer();
      viewModel(container).goBackToWelcome();
      expect(current(container), const SetupState.welcome(isConsentGiven: true));
    });
  });

  group('download', () {
    test('verifies, stores the hash and waits for the user before the chat', () async {
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      expect(current(container), const SetupState.installed());
      expect((await SharedPreferences.getInstance()).getString(verifiedShaKey), correctHash);
      viewModel(container).finish();
      expect(current(container), const SetupState.ready());
    });

    test('a double tap downloads once', () async {
      final container = await makeCheckedContainer();
      await Future.wait([viewModel(container).startDownload(), viewModel(container).startDownload()]);
      expect(installer.installCalls, 1);
    });

    test('back while downloading changes nothing', () async {
      final container = await makeCheckedContainer();
      final download = viewModel(container).startDownload();
      expect(current(container), isA<SetupDownloading>());
      viewModel(container).goBackToWelcome();
      expect(current(container), isA<SetupDownloading>());
      await download;
    });

    test('a network error fails without marking verified, then retry installs', () async {
      installer.installError = Exception('network');
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      expect(current(container), const SetupState.failed(SetupFailure.download));
      expect((await SharedPreferences.getInstance()).getString(verifiedShaKey), isNull);
      // The next launch must ask again, not retry on its own.
      expect((await SharedPreferences.getInstance()).getString(startedDownloadKey), isNull);
      installer.installError = null;
      await viewModel(container).retry();
      expect(current(container), const SetupState.installed());
      expect(installer.installCalls, 2);
    });

    test('retry after the disk filled up shows the device check, not another download', () async {
      installer.installError = Exception('no space left');
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      freeDiskMb = 1000;
      await viewModel(container).retry();
      expect((current(container) as SetupDeviceChecked).report.hasEnoughDisk, isFalse);
      expect(installer.installCalls, 1);
    });

    test('retry counts the partial file still on the device', () async {
      installer.installError = Exception('network');
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      freeDiskMb = 5400;
      downloadedMb = 3000;
      installer.installError = null;
      await viewModel(container).retry();
      expect(current(container), const SetupState.installed());
    });

    test('a hash mismatch uninstalls and fails, then retry downloads again', () async {
      hashResult = 'bad';
      final container = await makeCheckedContainer();
      await viewModel(container).startDownload();
      expect(current(container), const SetupState.failed(SetupFailure.hashMismatch));
      expect(installer.uninstalled, isNotEmpty);
      expect((await SharedPreferences.getInstance()).getString(startedDownloadKey), isNull);
      expect((await SharedPreferences.getInstance()).getString(verifiedShaKey), isNull);
      hashResult = correctHash;
      await viewModel(container).retry();
      expect(current(container), const SetupState.installed());
      expect(installer.installCalls, 2);
    });
  });
}
