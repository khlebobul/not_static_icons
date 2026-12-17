import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BracesSigmaIcon extends DrawIconBase {
  const BracesSigmaIcon({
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
      ..moveTo(15, 9)
      ..arcToPoint(const Offset(14.001, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.499, 8)
      ..arcToPoint(const Offset(9.083, 8.777),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(10.857, 11.447)
      ..arcToPoint(const Offset(10.857, 12.554),
          radius: const Radius.circular(1))
      ..lineTo(9.083, 15.224)
      ..arcToPoint(const Offset(9.499, 16),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(14.101, 16)
      ..arcToPoint(const Offset(15.001, 15.1),
          radius: const Radius.circular(0.9), clockwise: false),
    Path()
      ..moveTo(17, 21)
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(20, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 14)
      ..arcToPoint(const Offset(22, 12), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(2))
      ..lineTo(20, 5)
      ..arcToPoint(const Offset(18, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 3),
    Path()
      ..moveTo(7, 3)
      ..lineTo(6, 3)
      ..arcToPoint(const Offset(4, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 12), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(4, 14), radius: const Radius.circular(2))
      ..lineTo(4, 19)
      ..arcToPoint(const Offset(6, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sigma grows between the braces';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.44 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
