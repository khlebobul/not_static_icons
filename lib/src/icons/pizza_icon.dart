import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PizzaIcon extends DrawIconBase {
  const PizzaIcon({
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
      ..moveTo(12, 14)
      ..lineTo(11, 15),
    Path()
      ..moveTo(13.75, 18.25)
      ..lineTo(12.5, 19.67),
    Path()
      ..moveTo(17.775, 5.654)
      ..arcToPoint(const Offset(5.654, 17.774),
          radius: const Radius.circular(15.68), clockwise: false),
    Path()
      ..moveTo(18.8, 9.3)
      ..arcToPoint(const Offset(20.9, 17),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(21.964, 20.732)
      ..arcToPoint(const Offset(20.732, 21.964),
          radius: const Radius.circular(1))
      ..lineTo(2.732, 16.964)
      ..arcToPoint(const Offset(2.037, 15.732),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(15.732, 2.037),
          radius: const Radius.circular(19.68))
      ..arcToPoint(const Offset(16.964, 2.732),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slice tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.045 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
