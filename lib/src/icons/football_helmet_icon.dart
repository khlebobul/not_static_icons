import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FootballHelmetIcon extends DrawIconBase {
  const FootballHelmetIcon({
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
      ..moveTo(11, 13)
      ..arcToPoint(const Offset(14, 10), radius: const Radius.circular(3))
      ..lineTo(20.577, 10)
      ..cubicTo(21.209, 10, 21.684, 9.418, 21.483, 8.819)
      ..arcToPoint(const Offset(4.797, 18.936),
          radius: const Radius.circular(10), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(11, 16.368),
          radius: const Radius.circular(3.63), clockwise: false)
      ..close(),
    Path()
      ..moveTo(11, 14)
      ..lineTo(20, 14)
      ..arcToPoint(const Offset(22, 16), radius: const Radius.circular(2))
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(15, 17), radius: const Radius.circular(5))
      ..lineTo(15, 14),
    Path()
      ..moveTo(22, 18)
      ..lineTo(10.7, 18),
    Path()
      ..moveTo(7, 14)
      ..lineTo(7.01, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Helmet nods forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(.21 * pulse);
    canvas.translate(-12, -12);
    canvas.translate(12, 12);
    canvas.scale(1 - .17 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
