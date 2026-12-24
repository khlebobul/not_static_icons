import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImagePlusIcon extends DrawIconBase {
  const ImagePlusIcon({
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
      ..moveTo(16, 5)
      ..lineTo(22, 5),
    Path()
      ..moveTo(19, 2)
      ..lineTo(19, 8),
    Path()
      ..moveTo(21, 11.5)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(12.5, 3),
    Path()
      ..moveTo(21, 15)
      ..lineTo(17.914, 11.914)
      ..arcToPoint(const Offset(15.086, 11.914),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns a quarter turn and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(19, 5);
    canvas.rotate(math.pi / 2 * pulse);
    canvas.translate(-19, -5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
