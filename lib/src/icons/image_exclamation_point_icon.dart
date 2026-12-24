import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageExclamationPointIcon extends DrawIconBase {
  const ImageExclamationPointIcon({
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
      ..moveTo(16.99, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 9),
    Path()
      ..moveTo(17.286, 11.49)
      ..arcToPoint(const Offset(15.086, 11.914),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
    Path()
      ..moveTo(20.99, 13)
      ..lineTo(20.99, 17),
    Path()
      ..moveTo(20.99, 21)
      ..lineTo(21, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Exclamation mark jumps beside the photo';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
