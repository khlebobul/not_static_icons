import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonSwimmingIcon extends DrawIconBase {
  const PersonSwimmingIcon({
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
      ..moveTo(11, 10)
      ..lineTo(7, 15),
    Path()
      ..moveTo(2, 15)
      ..quadraticBezierTo(4.5, 17, 7, 15)
      ..quadraticBezierTo(9.5, 13, 12, 15)
      ..quadraticBezierTo(14.5, 17, 17, 15)
      ..quadraticBezierTo(19.5, 13, 22, 15),
    Path()
      ..moveTo(2, 20)
      ..quadraticBezierTo(4.5, 22, 7, 20)
      ..quadraticBezierTo(9.5, 18, 12, 20)
      ..quadraticBezierTo(14.5, 22, 17, 20)
      ..quadraticBezierTo(19.5, 18, 22, 20),
    Path()
      ..moveTo(6, 4)
      ..cubicTo(6, 4, 6.17, 8.706, 11, 10)
      ..cubicTo(11.978, 10.262, 13.092, 10.617, 13.745, 11)
      ..cubicTo(16.315, 12.507, 17, 15, 17, 15),
    Path()
      ..addOval(
          Rect.fromCircle(center: const Offset(14.914, 6.414), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Swimmer rises above the waves';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.4 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[4], Paint()..color = paint.color);
    canvas.restore();
  }
}
