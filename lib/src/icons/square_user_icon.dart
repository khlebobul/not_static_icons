import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareUserIcon extends DrawIconBase {
  const SquareUserIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 10), radius: 3)),
    Path()
      ..moveTo(7, 21)
      ..lineTo(7, 19)
      ..arcToPoint(const Offset(9, 17), radius: const Radius.circular(2))
      ..lineTo(15, 17)
      ..arcToPoint(const Offset(17, 19), radius: const Radius.circular(2))
      ..lineTo(17, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Head lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.4 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
