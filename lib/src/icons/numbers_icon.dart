import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NumbersIcon extends DrawIconBase {
  const NumbersIcon({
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
      ..moveTo(10, 4)
      ..lineTo(12.6, 2.05)
      ..arcToPoint(const Offset(13, 2.25), radius: const Radius.circular(0.25))
      ..lineTo(13, 10),
    Path()
      ..moveTo(16, 14.535)
      ..arcToPoint(const Offset(18, 14), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(18, 18), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(16, 21.465), radius: const Radius.circular(4)),
    Path()
      ..moveTo(8, 22)
      ..lineTo(4.5, 22)
      ..arcToPoint(const Offset(4, 21.5), radius: const Radius.circular(0.5))
      ..cubicTo(4, 18.82, 8, 18.568, 8, 16)
      ..arcToPoint(const Offset(6, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(4, 15),
          radius: const Radius.circular(2.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'One dips toward the other digits';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.3 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
