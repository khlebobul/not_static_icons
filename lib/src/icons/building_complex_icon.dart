import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BuildingComplexIcon extends DrawIconBase {
  const BuildingComplexIcon({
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
      ..moveTo(10, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(10, 8)
      ..lineTo(14, 8),
    Path()
      ..moveTo(14, 21)
      ..lineTo(14, 18)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 21),
    Path()
      ..moveTo(6, 10)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 9)
      ..arcToPoint(const Offset(20, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 7),
    Path()
      ..moveTo(6, 21)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(8, 3), radius: const Radius.circular(2))
      ..lineTo(16, 3)
      ..arcToPoint(const Offset(18, 5), radius: const Radius.circular(2))
      ..lineTo(18, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Window rows slide apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, pulse * 0.6);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * -0.6);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
