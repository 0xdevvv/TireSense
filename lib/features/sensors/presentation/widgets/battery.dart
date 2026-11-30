part of 'sensor_card.dart';

class _Battery extends StatefulWidget {
  static const _iconSize = 18.0;
  static const _pulseAnimation = Duration(milliseconds: 800);

  final int percent;
  final bool stale;

  const _Battery({
    required this.percent,
    required this.stale,
  });

  @override
  State<_Battery> createState() => _BatteryState();
}

class _BatteryState extends State<_Battery> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curve;
  late final Animation<double> _opacity;

  BatteryLevel get _level => BatteryLevel.of(widget.percent);
  bool get _shouldPulse => _level == BatteryLevel.low && !widget.stale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _Battery._pulseAnimation);
    _curve = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _opacity = Tween<double>(begin: 0.35, end: 1.0).animate(_curve);
    _syncPulse();
  }

  @override
  void didUpdateWidget(_Battery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.percent != widget.percent || oldWidget.stale != widget.stale) {
      _syncPulse();
    }
  }

  void _syncPulse() {
    if (_shouldPulse) {
      if (!_controller.isAnimating) {
        _controller.repeat(reverse: true);
      }
    } else {
      _controller.stop();
      _controller.value = 1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _level.color(theme, stale: widget.stale);
    final icon = Icon(
      _level.icon,
      size: _Battery._iconSize,
      color: color,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_shouldPulse)
          FadeTransition(
            key: const ValueKey('battery-pulse'),
            opacity: _opacity,
            child: icon,
          )
        else
          icon,
        const SizedBox(width: 4),
        Text(
          '${widget.percent}%',
          style: theme.textTheme.titleSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }
}
