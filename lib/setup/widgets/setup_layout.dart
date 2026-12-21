import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/app_shell.dart';
import '../../app/golly_mascot.dart';
import '../../l10n/app_localizations.dart';

const int _stepCount = 3;
const double _maxContentWidth = 640;

/// Below this height, divided by the text scale, the actions scroll with the content.
const double _minFixedActionsHeight = 320;

/// One onboarding step: a single column on phones, a side panel with the named steps on wide windows.
class SetupLayout extends StatelessWidget {
  const SetupLayout({
    super.key,
    required this.step,
    required this.title,
    required this.children,
    this.aboveAction,
    this.action,
    this.motion = GollyMotion.still,
  });

  /// From 1 to 3.
  final int step;
  final String title;
  final List<Widget> children;

  /// Kept visible with [action], outside the scrolling content, unless the window is too short.
  final Widget? aboveAction;
  final Widget? action;
  final GollyMotion motion;

  bool _isShort(BuildContext context) =>
      MediaQuery.sizeOf(context).height < MediaQuery.textScalerOf(context).scale(_minFixedActionsHeight);

  @override
  Widget build(BuildContext context) => Scaffold(body: isWideLayout(context) ? _buildWide(context) : _buildNarrow(context));

  Widget _buildNarrow(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
        _StepProgress(step: step),
        Expanded(
          child: _content(context, mascot: Center(child: GollyMascot(height: step == _stepCount ? 150 : 96, motion: motion))),
        ),
        if (!_isShort(context)) ..._actions,
      ]),
    ),
  );

  List<Widget> get _actions => [?aboveAction, ?action];

  Widget _buildWide(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SizedBox(
      width: math.min(360, MediaQuery.sizeOf(context).width * 0.38),
      child: _StepPanel(step: step, motion: motion),
    ),
    Expanded(
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
                Expanded(child: _content(context)),
                if (!_isShort(context)) ...[
                  ?aboveAction,
                  if (action != null) Align(alignment: Alignment.centerRight, child: action),
                ],
              ]),
            ),
          ),
        ),
      ),
    ),
  ]);

  Widget _content(BuildContext context, {Widget? mascot}) => SingleChildScrollView(
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: [
      ?mascot,
      // Announced when it changes: it tells the outcome of each step.
      Semantics(liveRegion: true, child: Text(title, style: Theme.of(context).textTheme.headlineSmall)),
      ...children,
      if (_isShort(context)) ..._actions,
    ]),
  );
}

class _StepProgress extends StatelessWidget {
  const _StepProgress({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: [
      Text(AppLocalizations.of(context).setupStepOf(step), style: Theme.of(context).textTheme.labelMedium),
      Row(spacing: 6, children: [
        for (var i = 1; i <= _stepCount; i++)
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: i <= step ? colors.primary : colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
      ]),
    ]);
  }
}

class _StepPanel extends StatelessWidget {
  const _StepPanel({required this.step, required this.motion});
  final int step;
  final GollyMotion motion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final names = [l10n.setupStepWelcome, l10n.setupStepDevice, l10n.setupStepInstall];
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 16, children: [
            Center(child: GollyMascot(height: 150, motion: motion)),
            for (final (index, name) in names.indexed) _StepName(number: index + 1, name: name, currentStep: step),
          ]),
        ),
      ),
    );
  }
}

class _StepName extends StatelessWidget {
  const _StepName({required this.number, required this.name, required this.currentStep});
  final int number;
  final String name;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDone = number < currentStep;
    final isCurrent = number == currentStep;
    return Semantics(
      label: isDone ? AppLocalizations.of(context).setupStepDone(name) : name,
      selected: isCurrent,
      excludeSemantics: true,
      child: Row(spacing: 12, children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: isDone ? colors.primary : colors.surfaceContainerHighest,
          foregroundColor: isDone ? colors.onPrimary : colors.onSurface,
          child: isDone ? const Icon(Icons.check, size: 18) : Text('$number', textScaler: TextScaler.noScaling),
        ),
        Expanded(
          child: Text(
            name,
            style: isCurrent
                ? const TextStyle(fontWeight: FontWeight.bold)
                : TextStyle(color: colors.onSurfaceVariant),
          ),
        ),
      ]),
    );
  }
}
