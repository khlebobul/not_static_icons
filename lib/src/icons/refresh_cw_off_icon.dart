import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RefreshCwOffIcon extends DrawIconBase {
  const RefreshCwOffIcon({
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
      ..moveTo(21, 8)
      ..lineTo(18.74, 5.74)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(9.75), clockwise: false)
      ..cubicTo(11, 3, 10.03, 3.16, 9.13, 3.47),
    Path()
      ..moveTo(8, 16)
      ..lineTo(3, 16)
      ..lineTo(3, 21),
    Path()
      ..moveTo(3, 12)
      ..cubicTo(3, 9.51, 4, 7.26, 5.64, 5.64),
    Path()
      ..moveTo(3, 16)
      ..lineTo(5.26, 18.26)
      ..arcToPoint(const Offset(12, 21),
          radius: const Radius.circular(9.75), clockwise: false)
      ..cubicTo(14.49, 21, 16.74, 20, 18.36, 18.36),
    Path()
      ..moveTo(21, 12)
      ..cubicTo(21, 13, 20.84, 13.97, 20.53, 14.87),
    Path()
      ..moveTo(21, 3)
      ..lineTo(21, 8)
      ..lineTo(16, 8),
    Path()
      ..moveTo(22, 22)
      ..lineTo(2, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
