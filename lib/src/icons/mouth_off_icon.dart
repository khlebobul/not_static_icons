import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MouthOffIcon extends DrawIconBase {
  const MouthOffIcon({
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
      ..moveTo(13.074, 7.417)
      ..arcToPoint(const Offset(16.063, 7.516),
          radius: const Radius.circular(2.6))
      ..cubicTo(17.892, 8.876, 19.116, 9.592, 21.542, 11.16)
      ..arcToPoint(const Offset(21.85, 12.528),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(20.233, 14.578),
          radius: const Radius.circular(11.6)),
    Path()
      ..moveTo(2, 12)
      ..arcToPoint(const Offset(12.99, 12.99),
          radius: const Radius.circular(50.5), clockwise: false),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(21, 11)
      ..arcToPoint(const Offset(22, 12), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(18.266, 12.61),
          radius: const Radius.circular(51)),
    Path()
      ..moveTo(7.695, 7.695)
      ..cubicTo(5.995, 8.942, 4.775, 9.662, 2.457, 11.159)
      ..arcToPoint(const Offset(2.15, 12.528),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(16.916, 16.916),
          radius: const Radius.circular(11.6), clockwise: false),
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
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
