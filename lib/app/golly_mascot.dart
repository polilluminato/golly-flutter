import 'package:material_ui/material_ui.dart';

enum GollyMotion { still, float, scan, breathe }

/// The mascot. Decorative: the text next to it says the same to a screen reader.
class GollyMascot extends StatefulWidget {
  const GollyMascot({super.key, required this.height, this.motion = GollyMotion.still});
  final double height;
  final GollyMotion motion;

  @override
  State<GollyMascot> createState() => _GollyMascotState();
}

class _GollyMascotState extends State<GollyMascot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);
  late final Animation<double> _eased = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateMotion();
  }

  @override
  void didUpdateWidget(GollyMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motion != widget.motion) _updateMotion();
  }

  void _updateMotion() {
    _controller.reset();
    if (MediaQuery.disableAnimationsOf(context)) return;
    switch (widget.motion) {
      case GollyMotion.still:
        return;
      case GollyMotion.float:
        _controller.repeat(reverse: true, period: const Duration(milliseconds: 1200));
      case GollyMotion.breathe:
        _controller.repeat(reverse: true, period: const Duration(milliseconds: 1400));
      case GollyMotion.scan:
        _controller.repeat(period: const Duration(milliseconds: 1800));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// A band of light that enters above the image and leaves below it.
  Shader _scanShader(Rect bounds, Color color) {
    final center = -1.4 + 2.8 * _controller.value;
    return LinearGradient(
      begin: Alignment(0, center - 0.3),
      end: Alignment(0, center + 0.3),
      colors: [color.withValues(alpha: 0), color.withValues(alpha: 0.75), color.withValues(alpha: 0)],
    ).createShader(bounds);
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return AnimatedBuilder(
      animation: _controller,
      child: Image.asset('assets/mascotte/golly.png', height: widget.height, excludeFromSemantics: true),
      builder: (context, child) => switch (widget.motion) {
        GollyMotion.still => child!,
        GollyMotion.float => Transform.translate(offset: Offset(0, -8 * _eased.value), child: child),
        GollyMotion.breathe => Transform.scale(scale: 1 + 0.04 * _eased.value, child: child),
        GollyMotion.scan => ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) => _scanShader(bounds, color),
          child: child,
        ),
      },
    );
  }
}
