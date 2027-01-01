import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareDashedXCornerIcon extends DrawIconBase {
  const SquareDashedXCornerIcon({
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
      ..moveTo(14, 3)
      ..lineTo(15, 3),
    Path()
      ..moveTo(16, 16)
      ..lineTo(21, 21),
    Path()
      ..moveTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2)),
    Path()
      ..moveTo(21, 16)
      ..lineTo(16, 21),
    Path()
      ..moveTo(21, 9)
      ..lineTo(21, 10),
    Path()
      ..moveTo(3, 14)
      ..lineTo(3, 15),
    Path()
      ..moveTo(3, 9)
      ..lineTo(3, 10),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2)),
    Path()
      ..moveTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(9, 21)
      ..lineTo(10, 21),
    Path()
      ..moveTo(9, 3)
      ..lineTo(10, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.save();
    canvas.translate(18.5, 18.5);
    canvas.rotate(0.75 * pulse);
    canvas.translate(-18.5, -18.5);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
