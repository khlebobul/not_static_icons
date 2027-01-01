import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquarePiIcon extends DrawIconBase {
  const SquarePiIcon({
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
      ..moveTo(7, 7)
      ..lineTo(17, 7),
    Path()
      ..moveTo(10, 7)
      ..lineTo(10, 17),
    Path()
      ..moveTo(16, 17)
      ..arcToPoint(const Offset(14, 15), radius: const Radius.circular(2))
      ..lineTo(14, 7),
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
