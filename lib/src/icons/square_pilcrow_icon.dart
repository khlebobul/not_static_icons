import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquarePilcrowIcon extends DrawIconBase {
  const SquarePilcrowIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(12, 12)
      ..lineTo(9.5, 12)
      ..arcToPoint(const Offset(9.5, 7), radius: const Radius.circular(2.5))
      ..lineTo(17, 7),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 17),
    Path()
      ..moveTo(16, 7)
      ..lineTo(16, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Symbol leans';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.22 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
