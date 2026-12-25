import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LocateOffIcon extends DrawIconBase {
  const LocateOffIcon({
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
      ..moveTo(12, 19)
      ..lineTo(12, 22),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 5),
    Path()
      ..moveTo(18.89, 13.24)
      ..arcToPoint(const Offset(10.76, 5.11),
          radius: const Radius.circular(7), clockwise: false),
    Path()
      ..moveTo(19, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(2, 12)
      ..lineTo(5, 12),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(7.05, 7.05)
      ..arcToPoint(const Offset(16.95, 16.95),
          radius: const Radius.circular(7), clockwise: false),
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
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
