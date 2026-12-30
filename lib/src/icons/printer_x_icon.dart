import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PrinterXIcon extends DrawIconBase {
  const PrinterXIcon({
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
      ..moveTo(12.531, 22)
      ..lineTo(7, 22)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(1))
      ..lineTo(6, 15)
      ..arcToPoint(const Offset(7, 14), radius: const Radius.circular(1))
      ..lineTo(13.377, 14),
    Path()
      ..moveTo(16.5, 16.5)
      ..lineTo(21.5, 21.5),
    Path()
      ..moveTo(16.5, 21.5)
      ..lineTo(21.5, 16.5),
    Path()
      ..moveTo(6, 18)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 11)
      ..arcToPoint(const Offset(4, 9), radius: const Radius.circular(2))
      ..lineTo(20, 9)
      ..arcToPoint(const Offset(22, 11), radius: const Radius.circular(2))
      ..lineTo(22, 12.5),
    Path()
      ..moveTo(6, 9)
      ..lineTo(6, 3)
      ..arcToPoint(const Offset(7, 2), radius: const Radius.circular(1))
      ..lineTo(17, 2)
      ..arcToPoint(const Offset(18, 3), radius: const Radius.circular(1))
      ..lineTo(18, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(19, 19);
    canvas.rotate(0.6 * pulse);
    canvas.translate(-19, -19);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
