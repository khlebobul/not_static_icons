import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DuckIcon extends DrawIconBase {
  const DuckIcon({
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
      ..moveTo(14, 7.5)
      ..lineTo(14.01, 7.5),
    Path()
      ..moveTo(17.744, 6)
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(2))
      ..lineTo(17.242, 10),
    Path()
      ..moveTo(9, 18)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(2, 13), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(3, 12), radius: const Radius.circular(1))
      ..lineTo(10.5, 12)
      ..arcToPoint(const Offset(10.8, 11.1),
          radius: const Radius.circular(0.5), clockwise: false)
      ..arcToPoint(const Offset(15.917, 11.297),
          radius: const Radius.circular(4.5), largeArc: true)
      ..arcToPoint(const Offset(20, 16), radius: const Radius.circular(4.75))
      ..arcToPoint(const Offset(4.13, 17.1),
          radius: const Radius.elliptical(8, 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Duck rocks on the water';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.13 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
