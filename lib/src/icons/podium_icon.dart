import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PodiumIcon extends DrawIconBase {
  const PodiumIcon({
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
      ..moveTo(12, 6)
      ..lineTo(12, 2)
      ..lineTo(11, 2),
    Path()
      ..moveTo(9, 15)
      ..arcToPoint(const Offset(8, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4, 14)
      ..arcToPoint(const Offset(3, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 20)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(21, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 17)
      ..arcToPoint(const Offset(20, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 16)
      ..arcToPoint(const Offset(15, 17),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(9, 21)
      ..lineTo(9, 11)
      ..arcToPoint(const Offset(10, 10), radius: const Radius.circular(1))
      ..lineTo(14, 10)
      ..arcToPoint(const Offset(15, 11), radius: const Radius.circular(1))
      ..lineTo(15, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'First place drops into position';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.7 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
