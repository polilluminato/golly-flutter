import 'package:flutter_local_ai/setup/compatibility.dart';
import 'package:flutter_local_ai/setup/setup_screen.dart';
import 'package:flutter_local_ai/setup/setup_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_app.dart';

class FixedSetup extends SetupViewModel {
  FixedSetup(this.fixed);
  final SetupState fixed;
  int retries = 0;
  @override
  SetupState build() => fixed;
  @override
  Future<void> retry() async => retries++;
}

void main() {
  testWidgets('incompatible shows actual and required RAM in GB', (tester) async {
    const state = SetupState.incompatible([CompatibilityIssue.ram(actualMb: 7800, requiredMb: 15000)]);
    await pumpApp(tester, const SetupScreen(), overrides: [setupViewModelProvider.overrideWith(() => FixedSetup(state))]);
    expect(find.textContaining('7,6 GB'), findsOneWidget);
    expect(find.textContaining('14,6 GB'), findsOneWidget);
  });

  testWidgets('download progress shows the percentage', (tester) async {
    await pumpApp(tester, const SetupScreen(),
        overrides: [setupViewModelProvider.overrideWith(() => FixedSetup(const SetupState.downloading(42)))]);
    expect(find.textContaining('42%'), findsOneWidget);
  });

  testWidgets('failure offers retry', (tester) async {
    final vm = FixedSetup(const SetupState.failed(SetupFailure.hashMismatch));
    await pumpApp(tester, const SetupScreen(), overrides: [setupViewModelProvider.overrideWith(() => vm)]);
    await tester.tap(find.text('Riprova'));
    expect(vm.retries, 1);
  });
}
