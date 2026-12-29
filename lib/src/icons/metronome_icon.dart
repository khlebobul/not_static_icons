import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MetronomeIcon extends DrawIconBase {
  const MetronomeIcon({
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
      ..moveTo(12, 11.4)
      ..lineTo(12, 9.1),
    Path()
      ..moveTo(12, 17)
      ..lineTo(18.59, 10.41),
    Path()
      ..moveTo(15.05, 5.7)
      ..lineTo(14.832, 5.009)
      ..arcToPoint(const Offset(9.169, 5.009),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(4.418, 19.695)
      ..arcToPoint(const Offset(5.37, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18.623, 21)
      ..arcToPoint(const Offset(19.574, 19.69),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18.45, 16.2),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pendulum swings across the dial';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 17);
    canvas.rotate(-1.57 * pulse);
    canvas.translate(-12, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
