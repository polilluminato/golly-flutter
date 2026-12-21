import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:golly/app/localization.dart';
import 'package:golly/llm/llm_view_model.dart';
import 'package:golly/routing/app_router.dart';
import 'package:golly/setup/compatibility.dart';
import 'package:golly/setup/device_capabilities.dart';
import 'package:golly/setup/model_installer.dart';
import 'package:golly/setup/setup_screen.dart';
import 'package:golly/setup/setup_view_model.dart';
import 'package:golly/setup/widgets/check_row.dart';
import 'package:golly/setup/widgets/setup_layout.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/chat_screen_test.dart' show FixedLlm, ready;
import '../helpers/pump_app.dart';
import 'setup_view_model_test.dart' show FakeInstaller, correctHash;

/// Reports [percent] once, then waits forever, like an Android download without a network.
class StuckInstaller extends FakeInstaller {
  late void Function(int percent) report;
  @override
  Future<void> install({required String url, required void Function(int percent) onProgress}) {
    report = onProgress;
    return Completer<void>().future;
  }
}

class FixedSetup extends SetupViewModel {
  FixedSetup(this.fixed);
  final SetupState fixed;
  final List<String> calls = [];
  @override
  SetupState build() => fixed;
  @override
  Future<void> retry() async => calls.add('retry');
  @override
  Future<void> recheckDevice() async => calls.add('recheck');
  @override
  void goBackToWelcome() => calls.add('back');
}

const okReport = DeviceReport(totalRamMb: 16000, requiredRamMb: 15000, freeDiskMb: 50000, requiredDiskMb: 8192);

void main() {
  Future<FixedSetup> pumpSetup(WidgetTester tester, SetupState state) async {
    setWindow(tester, const Size(400, 800));
    final viewModel = FixedSetup(state);
    await pumpApp(tester, const SetupScreen(), overrides: [setupViewModelProvider.overrideWith(() => viewModel)]);
    await tester.pump();
    return viewModel;
  }

  List<bool> done(WidgetTester tester) => [for (final row in tester.widgetList<CheckRow>(find.byType(CheckRow))) row.isDone];

  for (final (state, step) in [
    (const SetupState.welcome(isConsentGiven: false), 1),
    (const SetupState.checkingDevice(), 2),
    (const SetupState.deviceChecked(okReport), 2),
    (const SetupState.failed(SetupFailure.deviceCheck), 2),
    (const SetupState.downloading(42), 3),
    (const SetupState.verifying(0.5), 3),
    (const SetupState.failed(SetupFailure.download), 3),
    (const SetupState.installed(), 3),
  ]) {
    testWidgets('$state is step $step', (tester) async {
      await pumpSetup(tester, state);
      expect(find.text('Passo $step di 3'), findsOneWidget);
    });
  }

  for (final state in [const SetupState.starting(), const SetupState.ready()]) {
    testWidgets('$state shows a neutral indicator, not the onboarding', (tester) async {
      await pumpSetup(tester, state);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(SetupLayout), findsNothing);
    });
  }

  testWidgets('downloading shows the percentage', (tester) async {
    await pumpSetup(tester, const SetupState.downloading(42));
    expect(find.text('42%'), findsOneWidget);
  });

  testWidgets('verified but not yet activated: the chat cannot start', (tester) async {
    await pumpSetup(tester, const SetupState.verifying(1));
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
  });

  for (final (failure, row, ticks) in [
    (SetupFailure.download, 0, [false, false]),
    (SetupFailure.hashMismatch, 1, [false, false]),
    (SetupFailure.unexpected, 1, [true, false]),
  ]) {
    testWidgets('$failure shows on row $row and retries', (tester) async {
      final viewModel = await pumpSetup(tester, SetupState.failed(failure));
      expect(done(tester), ticks);
      final retry = find.descendant(of: find.byType(CheckRow).at(row), matching: find.text('Riprova'));
      await tester.tap(retry);
      expect(viewModel.calls, ['retry']);
    });
  }

  testWidgets('a failed device check retries', (tester) async {
    final viewModel = await pumpSetup(tester, const SetupState.failed(SetupFailure.deviceCheck));
    await tester.tap(find.text('Riprova'));
    expect(viewModel.calls, ['retry']);
  });

  testWidgets('system back leaves the device check for the welcome step', (tester) async {
    final viewModel = await pumpSetup(tester, const SetupState.deviceChecked(okReport));
    await tester.binding.handlePopRoute();
    expect(viewModel.calls, ['back']);
  });

  testWidgets('system back does nothing to a running download', (tester) async {
    final viewModel = await pumpSetup(tester, const SetupState.downloading(42));
    await tester.binding.handlePopRoute();
    expect(viewModel.calls, isEmpty);
  });

  testWidgets('system back leaves a running download going', (tester) async {
    SharedPreferences.setMockInitialValues({consentKey: true});
    final installer = StuckInstaller();
    setWindow(tester, const Size(400, 800));
    await pumpApp(tester, const SetupScreen(), overrides: [
      modelInstallerProvider.overrideWithValue(installer),
      deviceCapabilitiesProvider.overrideWith((_) async => const DeviceCapabilities(totalRamMb: 16000, freeDiskMb: 50000)),
    ]);
    await settle(tester);
    await tester.tap(find.text('Scarica il modello'));
    await settle(tester);
    await tester.binding.handlePopRoute();
    installer.report(50);
    await tester.pump();
    expect(find.text('50%'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 31));
  });

  testWidgets('from the first launch to the chat', (tester) async {
    setWindow(tester, const Size(400, 800));
    SharedPreferences.setMockInitialValues({});
    final installer = FakeInstaller();
    final router = GoRouter(initialLocation: Routes.setup, routes: appRoutes);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        modelInstallerProvider.overrideWithValue(installer),
        deviceCapabilitiesProvider.overrideWith((_) async => const DeviceCapabilities(totalRamMb: 16000, freeDiskMb: 50000)),
        sha256OfFileProvider.overrideWithValue((path, {onProgress}) async => correctHash),
        llmViewModelProvider.overrideWith(() => FixedLlm(ready(isGpu: true))),
      ],
      child: MaterialApp.router(
        locale: appLocale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: const [appLocale],
        routerConfig: router,
      ),
    ));
    await settle(tester);
    await tester.tap(find.textContaining('Sono un adulto'));
    await tester.pump();
    await tester.tap(find.text('Avanti'));
    await settle(tester);
    expect(installer.installCalls, 0);
    await tester.tap(find.text('Scarica il modello'));
    await settle(tester);
    await tester.tap(find.text('Inizia a chattare'));
    await settle(tester);
    expect(router.state.uri.path, Routes.newChat);
    expect(find.text('Di cosa vuoi parlare?'), findsOneWidget);
  });

  testWidgets('a download without progress says to check the connection, until it moves again', (tester) async {
    SharedPreferences.setMockInitialValues({consentKey: true});
    final installer = StuckInstaller();
    setWindow(tester, const Size(400, 800));
    await pumpApp(tester, const SetupScreen(), overrides: [
      modelInstallerProvider.overrideWithValue(installer),
      deviceCapabilitiesProvider.overrideWith((_) async => const DeviceCapabilities(totalRamMb: 16000, freeDiskMb: 50000)),
    ]);
    await settle(tester);
    await tester.tap(find.text('Scarica il modello'));
    await settle(tester);
    expect(find.textContaining('Controlla il Wi-Fi'), findsNothing);
    await tester.pump(const Duration(seconds: 30));
    await tester.pump();
    expect(find.textContaining('Controlla il Wi-Fi'), findsOneWidget);
    installer.report(3);
    await tester.pump();
    expect(find.textContaining('Controlla il Wi-Fi'), findsNothing);
    expect(find.text('3%'), findsOneWidget);
    // Desktop copies the finished file without reporting: that wait is not the network's fault.
    installer.report(100);
    await tester.pump(const Duration(seconds: 31));
    await tester.pump();
    expect(find.textContaining('Controlla il Wi-Fi'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 31));
  });
}
