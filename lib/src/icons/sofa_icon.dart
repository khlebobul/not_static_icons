import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SofaIcon extends DrawIconBase {
  const SofaIcon({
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
      ..moveTo(20, 9)
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(18, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 4)
      ..arcToPoint(const Offset(4, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 9),
    Path()
      ..moveTo(2, 16)
      ..arcToPoint(const Offset(4, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 18)
      ..arcToPoint(const Offset(22, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 11)
      ..arcToPoint(const Offset(18, 11),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 12.5)
      ..arcToPoint(const Offset(17.5, 13), radius: const Radius.circular(0.5))
      ..lineTo(6.5, 13)
      ..arcToPoint(const Offset(6, 12.5), radius: const Radius.circular(0.5))
      ..lineTo(6, 11)
      ..arcToPoint(const Offset(2, 11),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(4, 18)
      ..lineTo(4, 20),
    Path()
      ..moveTo(20, 18)
      ..lineTo(20, 20),
    Path()
      ..moveTo(12, 4)
      ..lineTo(12, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cushions compress';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12.0, 17.0);
    canvas.scale(1, 1 - 0.18 * pulse);
    canvas.translate(-12.0, -17.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
