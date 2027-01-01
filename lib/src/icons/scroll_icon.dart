import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScrollIcon extends DrawIconBase {
  const ScrollIcon({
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
      ..moveTo(19, 17)
      ..lineTo(19, 5)
      ..arcToPoint(const Offset(17, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 3),
    Path()
      ..moveTo(8, 21)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(21, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11, 17)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 19)
      ..arcToPoint(const Offset(6, 19),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(2, 7)
      ..arcToPoint(const Offset(3, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scroll rolls up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 3.0);
    canvas.scale(1, 1 - 0.19 * pulse);
    canvas.translate(-12.0, -3.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
