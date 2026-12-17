import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BaseballIcon extends DrawIconBase {
  const BaseballIcon({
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
      ..moveTo(2, 12)
      ..arcToPoint(const Offset(12, 2),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(22, 12)
      ..arcToPoint(const Offset(12, 22),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(11.5, 8.5)
      ..lineTo(9.5, 6.5),
    Path()
      ..moveTo(14.5, 17.5)
      ..lineTo(12.5, 15.5),
    Path()
      ..moveTo(17.5, 14.5)
      ..lineTo(15.5, 12.5),
    Path()
      ..moveTo(8.5, 11.5)
      ..lineTo(6.5, 9.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Seams spin around the ball';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(2.4 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
