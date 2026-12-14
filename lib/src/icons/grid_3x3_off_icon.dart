import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Grid3x3OffIcon extends DrawIconBase {
  const Grid3x3OffIcon({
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
      ..moveTo(15, 9.344)
      ..lineTo(15, 3),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20.414, 20.414)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(3.586, 3.586),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(20.656, 15)
      ..lineTo(21, 15),
    Path()
      ..moveTo(21, 9)
      ..lineTo(14.656, 9),
    Path()
      ..moveTo(3, 15)
      ..lineTo(15, 15)
      ..lineTo(15, 21),
    Path()
      ..moveTo(3, 9)
      ..lineTo(9, 9)
      ..lineTo(9, 21),
    Path()
      ..moveTo(8.656, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 15.343),
    Path()
      ..moveTo(9, 3)
      ..lineTo(9, 3.344),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses across the grid';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
