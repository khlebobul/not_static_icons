import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PrinterCheckIcon extends DrawIconBase {
  const PrinterCheckIcon({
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
      ..moveTo(13.5, 22)
      ..lineTo(7, 22)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(1))
      ..lineTo(6, 15)
      ..arcToPoint(const Offset(7, 14), radius: const Radius.circular(1))
      ..lineTo(17, 14)
      ..arcToPoint(const Offset(18, 15), radius: const Radius.circular(1))
      ..lineTo(18, 15.5),
    Path()
      ..moveTo(16, 19)
      ..lineTo(18, 21)
      ..lineTo(22, 17),
    Path()
      ..moveTo(6, 18)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 11)
      ..arcToPoint(const Offset(4, 9), radius: const Radius.circular(2))
      ..lineTo(20, 9)
      ..arcToPoint(const Offset(22, 11), radius: const Radius.circular(2))
      ..lineTo(22, 13),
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
  String get animationDescription => 'Check mark lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -1.4 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
