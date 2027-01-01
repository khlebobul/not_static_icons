import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SmartphoneUserRoundIcon extends DrawIconBase {
  const SmartphoneUserRoundIcon({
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
      ..moveTo(10, 18)
      ..lineTo(10.01, 18),
    Path()
      ..moveTo(21, 22)
      ..arcToPoint(const Offset(13, 22),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(9, 22)
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..lineTo(16, 8),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 15), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Head lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.4 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
