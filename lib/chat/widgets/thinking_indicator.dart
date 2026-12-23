import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Shown between sending a message and the first word of the reply: a pulsing spark and a funny verb.
class ThinkingIndicator extends StatefulWidget {
  const ThinkingIndicator({super.key});

  @override
  State<ThinkingIndicator> createState() => _ThinkingIndicatorState();
}

class _ThinkingIndicatorState extends State<ThinkingIndicator> with SingleTickerProviderStateMixin {
  // No ✳: some devices draw it as an emoji.
  static const _glyphs = ['·', '✢', '✶', '✻', '✶', '✢'];
  static const _stillGlyph = '✻';
  static const _colors = [Color(0xFF53DBC9), Color(0xFF4CC9F0), Color(0xFFFFD166), Color(0xFFFF8C42)];
  static const _pulsesPerRound = 3;

  final _random = math.Random();

  /// One round per verb.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..addStatusListener(_startNextRound);

  List<String> _verbs = const [];
  late int _verbIndex = _random.nextInt(1000);
  int _round = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _verbs = AppLocalizations.of(context).thinkingVerbs.split('|');
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.forward();
    }
  }

  void _startNextRound(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    setState(() {
      _round++;
      // A step shorter than the list never lands on the same verb.
      _verbIndex += 1 + _random.nextInt(_verbs.length - 1);
    });
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildGlyph(BuildContext context, Widget? _) {
    const framesPerRound = _pulsesPerRound * 6; // 6 glyphs per pulse
    final frame = math.min((_controller.value * framesPerRound).floor(), framesPerRound - 1);
    final pulse = _round * _pulsesPerRound + frame ~/ _glyphs.length;
    final isStill = MediaQuery.disableAnimationsOf(context);
    return Text(
      isStill ? _stillGlyph : _glyphs[frame % _glyphs.length],
      style: TextStyle(fontSize: 20, height: 1, color: _colors[pulse % _colors.length]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).thinkingLabel,
      liveRegion: true,
      excludeSemantics: true,
      child: Padding(
        // The bubble's margin plus its padding, so the reply starts at the same height.
        padding: const EdgeInsets.symmetric(vertical: 4 + 12),
        child: Row(spacing: 8, children: [
          // Fixed box: glyphs differ in size and must not move the verb.
          SizedBox.square(
            dimension: MediaQuery.textScalerOf(context).scale(24),
            child: Center(child: AnimatedBuilder(animation: _controller, builder: _buildGlyph)),
          ),
          Flexible(child: Text('${_verbs[_verbIndex % _verbs.length]}…', style: Theme.of(context).textTheme.bodyMedium)),
        ]),
      ),
    );
  }
}
