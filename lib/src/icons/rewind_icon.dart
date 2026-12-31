import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RewindIcon extends DrawIconBase {
  const RewindIcon({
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
      ..moveTo(12, 6)
      ..arcToPoint(const Offset(8.586, 4.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.586, 10.586)
      ..arcToPoint(const Offset(2.586, 13.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8.586, 19.414)
      ..arcToPoint(const Offset(12, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(22, 6)
      ..arcToPoint(const Offset(18.586, 4.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.586, 10.586)
      ..arcToPoint(const Offset(12.586, 13.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.586, 19.414)
      ..arcToPoint(const Offset(22, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows compress toward the left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2, 12);
    canvas.scale(1 - 0.18 * pulse, 1);
    canvas.translate(-2, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
