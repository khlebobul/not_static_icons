import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NutOffIcon extends DrawIconBase {
  const NutOffIcon({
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
      ..moveTo(11.868, 11.868)
      ..arcToPoint(const Offset(11.38, 12.12),
          radius: const Radius.circular(0.88))
      ..cubicTo(9.6, 12.4, 7.84, 11.95, 6.5, 11.5)
      ..cubicTo(6.5, 12.772, 6.271, 15.078, 5.847, 16.847)
      ..arcToPoint(const Offset(5.43, 18.21), radius: const Radius.circular(10))
      ..cubicTo(5.22, 18.73, 4.61, 18.76, 4.26, 18.33)
      ..arcToPoint(const Offset(4.937, 4.937),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(12.14, 6.485)
      ..arcToPoint(const Offset(16.847, 5.847),
          radius: const Radius.circular(27.4), clockwise: false)
      ..lineTo(20, 9)
      ..arcToPoint(const Offset(21.706, 16.05),
          radius: const Radius.circular(7.23)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20.707, 20.707)
      ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(1))
      ..lineTo(19, 21)
      ..cubicTo(17.931, 21, 17.352, 21.242, 16.515, 21.552)
      ..arcToPoint(const Offset(9.002, 20), radius: const Radius.circular(7.2))
      ..lineTo(5.847, 16.847),
    Path()
      ..moveTo(8.356, 2.7)
      ..arcToPoint(const Offset(18.33, 4.26), radius: const Radius.circular(10))
      ..cubicTo(18.76, 4.61, 18.73, 5.23, 18.21, 5.43)
      ..arcToPoint(const Offset(16.847, 5.847),
          radius: const Radius.circular(10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
