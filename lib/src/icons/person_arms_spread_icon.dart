import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonArmsSpreadIcon extends DrawIconBase {
  const PersonArmsSpreadIcon({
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
      ..moveTo(12, 8)
      ..lineTo(12, 14),
    Path()
      ..moveTo(16, 21)
      ..lineTo(15.41, 19.73)
      ..arcToPoint(const Offset(12, 14),
          radius: const Radius.circular(32.6), clockwise: false)
      ..arcToPoint(const Offset(8.59, 19.73),
          radius: const Radius.circular(32.6), clockwise: false)
      ..lineTo(8, 21),
    Path()
      ..moveTo(5, 6)
      ..cubicTo(5, 6, 8.5, 8, 12, 8)
      ..cubicTo(15.5, 8, 19, 6, 19, 6),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Figure dips at the knees';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 21);
    canvas.scale(1, 1 - 0.1 * pulse);
    canvas.translate(-12, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[3], Paint()..color = paint.color);
    canvas.restore();
  }
}
