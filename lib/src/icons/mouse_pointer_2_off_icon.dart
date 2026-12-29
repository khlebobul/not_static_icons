import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MousePointer2OffIcon extends DrawIconBase {
  const MousePointer2OffIcon({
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
      ..moveTo(12.1, 6.25)
      ..lineTo(4.38, 3.07)
      ..arcToPoint(const Offset(3.08, 4.38),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.25, 12.09),
    Path()
      ..moveTo(22, 2)
      ..lineTo(2, 22),
    Path()
      ..moveTo(7.9, 16.1)
      ..lineTo(10.07, 21.38)
      ..arcToPoint(const Offset(11.94, 21.34),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13.97, 15.76)
      ..arcToPoint(const Offset(15.77, 13.96), radius: const Radius.circular(3))
      ..lineTo(21.48, 11.88)
      ..arcToPoint(const Offset(21.38, 10.08),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.1, 7.9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
