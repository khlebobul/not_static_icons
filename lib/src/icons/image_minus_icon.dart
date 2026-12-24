import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageMinusIcon extends DrawIconBase {
  const ImageMinusIcon({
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
      ..moveTo(21, 9)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(12, 3),
    Path()
      ..moveTo(16, 5)
      ..lineTo(22, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
    Path()
      ..moveTo(21, 15)
      ..lineTo(17.914, 11.914)
      ..arcToPoint(const Offset(15.086, 11.914),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Minus contracts above the photo';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(19, 5);
    canvas.scale(1 - 0.45 * pulse, 1);
    canvas.translate(-19, -5);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
