import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RouteOffIcon extends DrawIconBase {
  const RouteOffIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 19), radius: 3)),
    Path()
      ..moveTo(9, 19)
      ..lineTo(17.5, 19)
      ..cubicTo(17.9, 19, 18.4, 18.9, 18.8, 18.8),
    Path()
      ..moveTo(5.2, 5.2)
      ..arcToPoint(const Offset(6.5, 12),
          radius: const Radius.elliptical(3.5, 3.53), clockwise: false)
      ..lineTo(12, 12),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(21, 15.3)
      ..arcToPoint(const Offset(17.7, 12),
          radius: const Radius.circular(3.5), clockwise: false),
    Path()
      ..moveTo(15, 5)
      ..lineTo(10.7, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 5), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
