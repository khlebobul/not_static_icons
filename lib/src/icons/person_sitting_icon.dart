import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonSittingIcon extends DrawIconBase {
  const PersonSittingIcon({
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
      ..moveTo(13, 18)
      ..lineTo(10.041, 18)
      ..arcToPoint(const Offset(7.082, 15.493),
          radius: const Radius.circular(3))
      ..lineTo(6, 9),
    Path()
      ..moveTo(17, 21)
      ..lineTo(17, 15)
      ..arcToPoint(const Offset(16, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.847, 14)
      ..arcToPoint(const Offset(10.861, 13.164),
          radius: const Radius.circular(1))
      ..lineTo(10, 8),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Seated figure nods';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0.8 * pulse, 0.65 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[2], Paint()..color = paint.color);
    canvas.restore();
  }
}
