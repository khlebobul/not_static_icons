import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonCyclingIcon extends DrawIconBase {
  const PersonCyclingIcon({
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
      ..moveTo(12, 17.5)
      ..lineTo(12, 14.828)
      ..arcToPoint(const Offset(11.414, 13.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.408, 11.408)
      ..arcToPoint(const Offset(9.461, 10.654),
          radius: const Radius.circular(0.5))
      ..lineTo(12.577, 8.317)
      ..arcToPoint(const Offset(13.293, 8.44),
          radius: const Radius.circular(0.5))
      ..lineTo(14.406, 10.11)
      ..arcToPoint(const Offset(16.07, 11),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 11),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 5), radius: 1)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(18.5, 17.5), radius: 3.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(5.5, 17.5), radius: 3.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cyclist leans forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 17.5);
    canvas.rotate(0.12 * pulse);
    canvas.translate(-12, -17.5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[1], Paint()..color = paint.color);
    canvas.restore();
  }
}
