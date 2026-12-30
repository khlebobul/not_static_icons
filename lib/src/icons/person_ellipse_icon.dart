import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonEllipseIcon extends DrawIconBase {
  const PersonEllipseIcon({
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
      ..lineTo(12, 12.077),
    Path()
      ..moveTo(14, 18)
      ..lineTo(13.903, 17.321)
      ..arcToPoint(const Offset(12, 12.077),
          radius: const Radius.circular(13.6), clockwise: false)
      ..arcToPoint(const Offset(10.097, 17.321),
          radius: const Radius.circular(13.6), clockwise: false)
      ..lineTo(10, 18),
    Path()
      ..moveTo(6.43, 14.678)
      ..cubicTo(3.758, 15.396, 2, 16.616, 2, 18)
      ..cubicTo(2, 20.21, 6.477, 22, 12, 22)
      ..cubicTo(17.523, 22, 22, 20.21, 22, 18)
      ..cubicTo(22, 16.616, 20.242, 15.396, 17.57, 14.678),
    Path()
      ..moveTo(8, 11)
      ..cubicTo(8, 11, 9.932, 7, 12, 7)
      ..cubicTo(14.068, 7, 16, 11, 16, 11),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 3), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ellipse narrows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[4], Paint()..color = paint.color);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.14 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
