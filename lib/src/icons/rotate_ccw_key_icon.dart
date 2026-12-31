import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCcwKeyIcon extends DrawIconBase {
  const RotateCcwKeyIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 13),
    Path()
      ..moveTo(12, 9)
      ..lineTo(14, 9),
    Path()
      ..moveTo(3, 12)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(9), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(5.26, 5.74),
          radius: const Radius.circular(9.74), clockwise: false)
      ..lineTo(3, 8),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 8)
      ..lineTo(8, 8),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 15), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Key turns counterclockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(-1.3 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
