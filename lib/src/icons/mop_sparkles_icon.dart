import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MopSparklesIcon extends DrawIconBase {
  const MopSparklesIcon({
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
      ..moveTo(10, 22)
      ..arcToPoint(const Offset(7, 19), radius: const Radius.circular(3)),
    Path()
      ..moveTo(10, 22)
      ..cubicTo(12.761, 22, 15, 20.21, 15, 18)
      ..cubicTo(10.58, 18, 10.92, 13, 6.5, 13)
      ..arcToPoint(const Offset(6.5, 22),
          radius: const Radius.circular(4.501), clockwise: false)
      ..close(),
    Path()
      ..moveTo(10, 3)
      ..lineTo(8, 3),
    Path()
      ..moveTo(12.5, 11.5)
      ..lineTo(22, 2),
    Path()
      ..moveTo(20, 13)
      ..lineTo(20, 17),
    Path()
      ..moveTo(22, 15)
      ..lineTo(18, 15),
    Path()
      ..moveTo(4, 5)
      ..lineTo(4, 9),
    Path()
      ..moveTo(6, 7)
      ..lineTo(2, 7),
    Path()
      ..moveTo(6.98, 13.02)
      ..lineTo(9.645, 10.356)
      ..arcToPoint(const Offset(11.355, 10.356),
          radius: const Radius.circular(1.21))
      ..lineTo(13.645, 12.644)
      ..arcToPoint(const Offset(13.645, 14.356),
          radius: const Radius.circular(1.21))
      ..lineTo(11.557, 16.443),
    Path()
      ..moveTo(9, 2)
      ..lineTo(9, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clean surfaces sparkle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(9, 3);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-9, -3);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(20, 15);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-20, -15);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(4, 7);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-4, -7);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
