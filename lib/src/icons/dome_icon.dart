import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DomeIcon extends DrawIconBase {
  const DomeIcon({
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
      ..moveTo(10, 21)
      ..lineTo(10, 18)
      ..arcToPoint(const Offset(14, 18), radius: const Radius.circular(2))
      ..lineTo(14, 21),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18, 21),
    Path()
      ..moveTo(22, 19)
      ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(2))
      ..lineTo(4, 21)
      ..arcToPoint(const Offset(2, 19), radius: const Radius.circular(2))
      ..lineTo(2, 13)
      ..arcToPoint(const Offset(3, 12), radius: const Radius.circular(1))
      ..lineTo(21, 12)
      ..arcToPoint(const Offset(22, 13), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(4, 12)
      ..arcToPoint(const Offset(20, 12), radius: const Radius.circular(8)),
    Path()
      ..moveTo(6, 12)
      ..lineTo(6, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dome finial bobs';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.8);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
