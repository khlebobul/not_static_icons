import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GolfBallIcon extends DrawIconBase {
  const GolfBallIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()
      ..moveTo(10, 16)
      ..lineTo(10.01, 16),
    Path()
      ..moveTo(13, 13)
      ..lineTo(13.01, 13),
    Path()
      ..moveTo(14, 17)
      ..lineTo(14.01, 17),
    Path()
      ..moveTo(16, 10)
      ..lineTo(16.01, 10),
    Path()
      ..moveTo(17, 14)
      ..lineTo(17.01, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dimples spin across the ball';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(2.7 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
