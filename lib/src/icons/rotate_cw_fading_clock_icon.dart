import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCwFadingClockIcon extends DrawIconBase {
  const RotateCwFadingClockIcon({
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
      ..moveTo(12, 3)
      ..arcToPoint(const Offset(18.74, 5.74),
          radius: const Radius.circular(9.75)),
    Path()
      ..moveTo(18.74, 5.74)
      ..lineTo(21, 8),
    Path()
      ..moveTo(21, 8)
      ..lineTo(21, 3),
    Path()
      ..moveTo(7.5, 19.794)
      ..cubicTo(1.5, 16.33, 1.5, 7.67, 7.5, 4.206),
    Path()
      ..moveTo(7.5, 4.206)
      ..arcToPoint(const Offset(12, 3), radius: const Radius.circular(9)),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 12)
      ..lineTo(16, 14),
    Path()
      ..moveTo(14, 20.775)
      ..arcToPoint(const Offset(12, 21), radius: const Radius.circular(9)),
    Path()
      ..moveTo(19, 17.656)
      ..arcToPoint(const Offset(17.5, 19.112),
          radius: const Radius.circular(9)),
    Path()
      ..moveTo(21, 12)
      ..arcToPoint(const Offset(20.772, 14), radius: const Radius.circular(9)),
    Path()
      ..moveTo(21, 8)
      ..lineTo(16, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands turn forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.7 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
