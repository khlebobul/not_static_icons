import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageDownIcon extends DrawIconBase {
  const ImageDownIcon({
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
      ..moveTo(10.3, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 15)
      ..lineTo(17.9, 11.9)
      ..arcToPoint(const Offset(15.086, 11.914),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
    Path()
      ..moveTo(14, 19)
      ..lineTo(17, 22)
      ..lineTo(17, 16.5),
    Path()
      ..moveTo(17, 22)
      ..lineTo(20, 19),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Download arrow bounces beside the photo';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -1.6 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
