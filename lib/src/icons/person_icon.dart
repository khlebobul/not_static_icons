import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonIcon extends DrawIconBase {
  const PersonIcon({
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
      ..moveTo(15, 21)
      ..lineTo(14.422, 19.266)
      ..arcToPoint(const Offset(12, 14),
          radius: const Radius.circular(26.6), clockwise: false)
      ..arcToPoint(const Offset(9.578, 19.266),
          radius: const Radius.circular(26.6), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(7, 13)
      ..cubicTo(7, 13, 9.415, 8, 12, 8)
      ..cubicTo(14.585, 8, 17, 13, 17, 13),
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
