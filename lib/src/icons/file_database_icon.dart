import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FileDatabaseIcon extends DrawIconBase {
  const FileDatabaseIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 20)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.elliptical(5, 2))
      ..lineTo(2, 12),
    Path()
      ..moveTo(12, 16)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.elliptical(5, 2)),
    Path()
      ..moveTo(14, 2)
      ..lineTo(14, 7)
      ..arcToPoint(const Offset(15, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20, 8),
    Path()
      ..moveTo(4, 6.3)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(15.706, 2.706),
          radius: const Radius.circular(2.4))
      ..lineTo(19.294, 6.294)
      ..arcToPoint(const Offset(20, 8), radius: const Radius.circular(2.4))
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..lineTo(15.57, 22),
    Path()
      ..addOval(
          Rect.fromCenter(center: const Offset(7, 12), width: 10, height: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Database bobs beside the file';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.85);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
