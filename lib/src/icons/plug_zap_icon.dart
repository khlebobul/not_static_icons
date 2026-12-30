import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlugZapIcon extends DrawIconBase {
  const PlugZapIcon({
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
      ..moveTo(6.3, 20.3)
      ..arcToPoint(const Offset(9.7, 20.3),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(12, 18)
      ..lineTo(6, 12)
      ..lineTo(3.7, 14.3)
      ..arcToPoint(const Offset(3.7, 17.7),
          radius: const Radius.circular(2.4), clockwise: false)
      ..close(),
    Path()
      ..moveTo(2, 22)
      ..lineTo(5, 19),
    Path()
      ..moveTo(7.5, 13.5)
      ..lineTo(10, 11),
    Path()
      ..moveTo(10.5, 16.5)
      ..lineTo(13, 14),
    Path()
      ..moveTo(18, 3)
      ..lineTo(14, 7)
      ..lineTo(20, 7)
      ..lineTo(16, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bolt flashes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.84 * pulse));
    canvas.drawPath(_paths[4], paint);
  }
}
