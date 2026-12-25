import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleDollarSignOffIcon extends DrawIconBase {
  const CircleDollarSignOffIcon({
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
      ..moveTo(12, 18)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 6.344)
      ..lineTo(12, 6),
    Path()
      ..moveTo(15.414, 15.414)
      ..arcToPoint(const Offset(14, 16), radius: const Radius.circular(2))
      ..lineTo(8, 16),
    Path()
      ..moveTo(16, 8)
      ..lineTo(13.656, 8),
    Path()
      ..moveTo(19.071, 19.071)
      ..arcToPoint(const Offset(4.93, 4.93), radius: const Radius.circular(1)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(8.357, 2.687)
      ..arcToPoint(const Offset(21.313, 15.643),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(8.586, 8.586)
      ..arcToPoint(const Offset(10, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
