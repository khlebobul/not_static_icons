import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonsHoldingHandsIcon extends DrawIconBase {
  const PersonsHoldingHandsIcon({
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
      ..moveTo(10, 21)
      ..lineTo(9.422, 19.266)
      ..arcToPoint(const Offset(7, 14),
          radius: const Radius.circular(26.6), clockwise: false)
      ..arcToPoint(const Offset(4.578, 19.266),
          radius: const Radius.circular(26.6), clockwise: false)
      ..lineTo(4, 21),
    Path()
      ..moveTo(17, 8)
      ..lineTo(17, 14),
    Path()
      ..moveTo(2, 13)
      ..cubicTo(2, 13, 4.415, 8, 7, 8)
      ..cubicTo(9.585, 8, 12, 13, 12, 13)
      ..cubicTo(12, 13, 14.415, 8, 17, 8)
      ..cubicTo(19.585, 8, 22, 13, 22, 13),
    Path()
      ..moveTo(20, 21)
      ..lineTo(19.422, 19.266)
      ..arcToPoint(const Offset(17, 14),
          radius: const Radius.circular(26.6), clockwise: false)
      ..arcToPoint(const Offset(14.578, 19.266),
          radius: const Radius.circular(26.6), clockwise: false)
      ..lineTo(14, 21),
    Path()
      ..moveTo(7, 8)
      ..lineTo(7, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 4), radius: 1)),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 4), radius: 1)),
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
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[5], Paint()..color = paint.color);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[6], Paint()..color = paint.color);
    canvas.restore();
  }
}
