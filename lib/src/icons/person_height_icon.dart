import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonHeightIcon extends DrawIconBase {
  const PersonHeightIcon({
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
      ..moveTo(11, 21)
      ..lineTo(10.422, 19.266)
      ..arcToPoint(const Offset(8, 14),
          radius: const Radius.circular(26.6), clockwise: false)
      ..arcToPoint(const Offset(5.578, 19.266),
          radius: const Radius.circular(26.6), clockwise: false)
      ..lineTo(5, 21),
    Path()
      ..moveTo(21, 12)
      ..lineTo(17, 12),
    Path()
      ..moveTo(21, 16)
      ..lineTo(19, 16),
    Path()
      ..moveTo(21, 20)
      ..lineTo(17, 20),
    Path()
      ..moveTo(21, 4)
      ..lineTo(17, 4),
    Path()
      ..moveTo(21, 8)
      ..lineTo(19, 8),
    Path()
      ..moveTo(3, 13)
      ..cubicTo(3, 13, 5.415, 8, 8, 8)
      ..cubicTo(10.585, 8, 13, 13, 13, 13),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Figure ducks beside the ruler';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(8, 21);
    canvas.scale(1, 1 - 0.16 * pulse);
    canvas.translate(-8, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[8], Paint()..color = paint.color);
    canvas.restore();
  }
}
