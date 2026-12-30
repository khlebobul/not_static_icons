import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NfcIcon extends DrawIconBase {
  const NfcIcon({
    super.key,
    super.size,
    super.color,
    super.hoverColor,
    super.animationDuration,
    super.strokeWidth,
    super.reverseOnExit,
    super.enableTouchInteraction,
    super.infiniteLoop,
    super.onTap,
    super.interactive,
    super.controller,
  });

  static final _paths = <Path>[
    Path()
      ..moveTo(6, 8.32)
      ..arcToPoint(const Offset(6, 15.68), radius: const Radius.circular(7.43)),
    Path()
      ..moveTo(9.46, 6.21)
      ..arcToPoint(const Offset(9.46, 17.79),
          radius: const Radius.circular(11.76)),
    Path()
      ..moveTo(12.91, 4.1)
      ..arcToPoint(const Offset(12.92, 19.9),
          radius: const Radius.circular(15.91)),
    Path()
      ..moveTo(16.37, 2)
      ..arcToPoint(const Offset(16.37, 22),
          radius: const Radius.circular(20.16)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal waves contract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(6, 12);
    canvas.scale(1 - 0.2 * pulse);
    canvas.translate(-6, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
