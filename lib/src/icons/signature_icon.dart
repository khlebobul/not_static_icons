import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SignatureIcon extends DrawIconBase {
  const SignatureIcon({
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
      ..moveTo(21, 17)
      ..lineTo(18.844, 15.132)
      ..arcToPoint(const Offset(18, 15.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(18, 16)
      ..arcToPoint(const Offset(17, 17), radius: const Radius.circular(1))
      ..lineTo(15, 17)
      ..arcToPoint(const Offset(14, 16), radius: const Radius.circular(1))
      ..cubicTo(14, 13.455, 10.009, 12.03, 5.5, 12)
      ..arcToPoint(const Offset(5.5, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(9.653, 17, 10.245, 5.705, 11.208, 3.5)
      ..arcToPoint(const Offset(14.518, 6.784),
          radius: const Radius.circular(2.5), largeArc: true),
    Path()
      ..moveTo(3, 21)
      ..lineTo(21, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Underline retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(3.0, 21.0);
    canvas.scale(1 - 0.55 * pulse, 1);
    canvas.translate(-3.0, -21.0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
