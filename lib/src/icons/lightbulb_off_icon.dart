import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LightbulbOffIcon extends DrawIconBase {
  const LightbulbOffIcon({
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
      ..moveTo(16.8, 11.2)
      ..cubicTo(17.6, 10.3, 18, 9.2, 18, 8)
      ..arcToPoint(const Offset(8.7, 3),
          radius: const Radius.circular(6), clockwise: false),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(6.3, 6.3)
      ..arcToPoint(const Offset(7.5, 11.5),
          radius: const Radius.circular(4.67), clockwise: false)
      ..cubicTo(8.2, 12.2, 8.8, 13, 9, 14),
    Path()
      ..moveTo(9, 18)
      ..lineTo(15, 18),
    Path()
      ..moveTo(10, 22)
      ..lineTo(14, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
