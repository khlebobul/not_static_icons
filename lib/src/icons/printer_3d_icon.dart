import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Printer3DIcon extends DrawIconBase {
  const Printer3DIcon({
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
      ..moveTo(10, 11)
      ..lineTo(10, 12),
    Path()
      ..moveTo(12, 8)
      ..lineTo(20, 8),
    Path()
      ..moveTo(15, 20)
      ..lineTo(15, 17)
      ..arcToPoint(const Offset(14, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 16)
      ..arcToPoint(const Offset(8, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 20),
    Path()
      ..moveTo(4, 20)
      ..lineTo(20, 20),
    Path()
      ..moveTo(4, 22)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(18, 2)
      ..arcToPoint(const Offset(20, 4), radius: const Radius.circular(2))
      ..lineTo(20, 22),
    Path()
      ..moveTo(4, 8)
      ..lineTo(8, 8),
    Path()
      ..moveTo(8.635, 10.093)
      ..arcToPoint(const Offset(8, 8.631), radius: const Radius.circular(2))
      ..lineTo(8, 7)
      ..arcToPoint(const Offset(9, 6), radius: const Radius.circular(1))
      ..lineTo(11, 6)
      ..arcToPoint(const Offset(12, 7), radius: const Radius.circular(1))
      ..lineTo(12, 9)
      ..arcToPoint(const Offset(11.707, 9.707),
          radius: const Radius.circular(1))
      ..lineTo(10.707, 10.707)
      ..arcToPoint(const Offset(9.293, 10.707),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Print head slides right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    final shift = 4 * pulse;
    canvas.drawLine(Offset(12 + shift, 8), const Offset(20, 8), paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawLine(const Offset(4, 8), Offset(8 + shift, 8), paint);
    canvas.save();
    canvas.translate(shift, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
