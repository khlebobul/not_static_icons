import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeadphoneOffIcon extends DrawIconBase {
  const HeadphoneOffIcon({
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
      ..moveTo(21, 14)
      ..lineTo(19.657, 14),
    Path()
      ..moveTo(9.128, 3.47)
      ..arcToPoint(const Offset(21, 12), radius: const Radius.circular(9))
      ..lineTo(21, 15.343),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20.414, 20.414)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(16, 19), radius: const Radius.circular(2))
      ..lineTo(16, 16),
    Path()
      ..moveTo(3, 14)
      ..lineTo(6, 14)
      ..arcToPoint(const Offset(8, 16), radius: const Radius.circular(2))
      ..lineTo(8, 19)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 12)
      ..arcToPoint(const Offset(5.636, 5.636),
          radius: const Radius.circular(9)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash contracts and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .52 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
