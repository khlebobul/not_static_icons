import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LandmarkIcon extends DrawIconBase {
  const LandmarkIcon({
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
      ..moveTo(10, 18)
      ..lineTo(10, 11),
    Path()
      ..moveTo(11.119, 2.205)
      ..arcToPoint(const Offset(12.881, 2.205),
          radius: const Radius.circular(2))
      ..lineTo(20.721, 6.051)
      ..arcToPoint(const Offset(20.5, 7), radius: const Radius.circular(0.5))
      ..lineTo(3.5, 7)
      ..arcToPoint(const Offset(3.28, 6.051),
          radius: const Radius.circular(0.5))
      ..close(),
    Path()
      ..moveTo(14, 18)
      ..lineTo(14, 11),
    Path()
      ..moveTo(18, 18)
      ..lineTo(18, 11),
    Path()
      ..moveTo(3, 22)
      ..lineTo(21, 22),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Columns rise toward the roof';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, -1.6 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
